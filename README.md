# dotfiles

新しい Mac に入れるものと、その設定をまとめたリポジトリです。
Homebrew（`Brewfile`）で入れられる CLI・アプリと、主な設定ファイル（Git / Karabiner-Elements / zsh）をコード管理しています。

## 全体の流れ

新しい Mac では、上から順に進めます。

| # | やること | 入れ方 |
| --- | --- | --- |
| 1 | [Xcode](#1-xcode) | App Store（時間がかかるので最初に開始） |
| 2 | [Homebrew](#2-homebrew) | 公式サイトのコマンド |
| 3 | [このリポジトリと setup.sh](#3-このリポジトリと-setupsh) | `./setup.sh` で一括インストール＆設定リンク |
| 4 | [入れたあとの設定](#4-入れたあとの設定) | 権限許可・ログイン・Xcode 初期設定 |

## このリポジトリのファイル

| ファイル | 中身 | リンク先 |
| --- | --- | --- |
| `setup.sh` | `brew bundle`・設定リンク・`uv` の Python 導入をまとめて実行 | — |
| `Brewfile` | Homebrew で入れる CLI とアプリの一覧 | — |
| `config/git/config` | Git の名前・メール（GitHub noreply） | `~/.gitconfig` |
| `config/karabiner/karabiner.json` | ANSI キーボード設定、左 option→英数 / 右 option→かな | `~/.config/karabiner`（フォルダごと） |
| `config/zsh/zprofile` | Homebrew の PATH 設定 | `~/.zprofile` |
| `config/zsh/zshrc` | `~/.local/bin` の PATH 設定と `~/.zshrc.local` の読み込み | `~/.zshrc` |
| `bin/op-ai` | 1Password Service Account 用の非対話 CLI ラッパー（macOS キーチェーン参照） | `~/.local/bin/op-ai` |

## 新しい Mac のセットアップ

### 1. Xcode

ダウンロードに時間がかかるので、最初に始めておきます。

- [App Store](https://apps.apple.com/jp/app/xcode/id497799835)

### 2. Homebrew

- [インストール方法（公式）](https://brew.sh/ja/)

インストールの最後に表示される「Next steps」のコマンドを実行して、`brew` コマンドを使えるようにします（手順 3 で `~/.zprofile` をリンクすると、それ以降も自動で読み込まれます）。

### 3. このリポジトリと setup.sh

Karabiner-Elements を起動する**前**に実行します。

```bash
git clone https://github.com/gawasa29/dotfiles.git ~/work/dotfiles
cd ~/work/dotfiles
./setup.sh
```

`./setup.sh` は次の 3 つをまとめて実行します（何度実行しても安全で、すでに設定ファイルやフォルダがある場合は `.bak.<日時>` に退避してからリンクを貼ります）。

1. `Brewfile` の CLI・アプリを `brew bundle` で一括インストール
2. Git / zsh / Karabiner-Elements の設定ファイルをシンボリックリンク（Karabiner-Elements は公式の推奨どおり `~/.config/karabiner` フォルダごとリンクし、自動生成される `assets/`・`automatic_backups/` は `.gitignore` で除外）
3. `uv python install --default` で新しい Python をデフォルトに設定

終わったら新しいターミナルを開きます（`which python3` が `~/.local/bin/python3` になっていれば OK です）。マシン固有のシェル設定は `~/.zshrc.local` に書くと自動で読み込まれます。

`Brewfile` で入るものは次のとおりです。

**CLI**

| 名前 | 用途 | 公式 |
| --- | --- | --- |
| `ffmpeg` | 動画や音声の変換・処理（yt-dlp でも使う） | [リンク](https://ffmpeg.org/) |
| `gh` | GitHub の操作 | [リンク](https://cli.github.com/) |
| `node` | Node.js と npm | [リンク](https://nodejs.org/) |
| `uv` | Python とそのパッケージの管理 | [リンク](https://docs.astral.sh/uv/) |
| `yt-dlp` | 動画や音声のダウンロード | [リンク](https://github.com/yt-dlp/yt-dlp) |
| `1password-cli` | ターミナルから 1Password を使う | [リンク](https://developer.1password.com/docs/cli/get-started/) |
| `antigravity-cli` | Google Antigravity の CLI（`agy` コマンド） | [リンク](https://antigravity.google/product/antigravity-cli) |
| `claude-code` | Anthropic の Claude Code CLI（`claude` コマンド） | [リンク](https://claude.com/product/claude-code) |
| `codex` | OpenAI の Codex CLI（`codex` コマンド） | [リンク](https://github.com/openai/codex) |
| `grok-build` | xAI の Grok CLI（`grok` コマンド） | [リンク](https://grok.com/product/build) |

**アプリ**

| 名前 | 用途 | 公式 |
| --- | --- | --- |
| `1password` | パスワード管理 | [リンク](https://1password.com/) |
| `antigravity` | Google の AI エージェント | [リンク](https://antigravity.google/) |
| `chatgpt` | ChatGPT デスクトップアプリ | [リンク](https://chatgpt.com/) |
| `claude` | Claude デスクトップアプリ | [リンク](https://claude.com/download) |
| `discord` | チャット・通話アプリ | [リンク](https://discord.com/) |
| `google-chrome` | ブラウザ | [リンク](https://www.google.com/chrome/) |
| `google-gemini` | Google Gemini デスクトップアプリ | [リンク](https://gemini.google/desktop/) |
| `karabiner-elements` | キーボードのカスタマイズ | [リンク](https://karabiner-elements.pqrs.org/) |
| `linear` | 開発のタスク・イシュー管理 | [リンク](https://linear.app/) |
| `obsidian` | メモアプリ | [リンク](https://obsidian.md/) |
| `tailscale-app` | VPN（端末どうしを安全につなぐ） | [リンク](https://tailscale.com/) |
| `zed` | エディタ | [リンク](https://zed.dev/) |

### 4. 入れたあとの設定

ここからは、ログインや OS の権限許可など、手動で進める作業です。

#### 最初に済ませる 2 つ

**1Password にサインインし、CLI と連携する**

ほかのアプリのサインインに使うので、最初に済ませます。

- 1Password を開いてサインインする
- Settings > Developer で「Integrate with 1Password CLI」をオンにする（日本語表示では名前が違うことがあります）

**Karabiner-Elements の権限を許可する**

Karabiner-Elements を起動し、画面の案内に従って次の 4 つを許可します（キーボード種別 ANSI と、左 option→英数 / 右 option→かな の設定は手順 3 で反映済みです）。

- バックグラウンドでの実行
- アクセシビリティ
- 入力監視
- ドライバ機能拡張

#### ターミナルで実行する設定

**1Password Service Account トークンをキーチェーンへ登録する（`op-ai` 用・任意）**

自動化専用ボールトだけを Touch ID なしで読みたい場合は、1Password の Service Account トークン（`ops_...`）を macOS キーチェーンへ登録します（普段の `op` コマンドは従来通り Touch ID 付きで動作します）。

```bash
security add-generic-password -U \
  -a "$USER" \
  -s "op-ai-service-account-token" \
  -l "1Password Service Account (Automation)" \
  -w "$(op read 'op://<VAULT_NAME>/<SERVICE_ACCOUNT_TOKEN_ITEM>/password')" \
  -T /usr/bin/security
```

登録できたら、Touch ID なしで対象ボールトだけ見えるか確かめます。

```bash
op-ai vault list
```

**GitHub にログインし、Git の SSH 鍵を作る**

```bash
gh auth login --git-protocol ssh
```

- 画面の質問に答えると、ブラウザで GitHub にログインします。
- SSH 鍵（`~/.ssh/id_ed25519`）がまだ無いので、新しく作って GitHub に登録するか聞かれます。作るを選びます。
- これで、`git clone`・`git push` などが SSH でつながるようになります（[gh 公式の説明](https://cli.github.com/manual/gh_auth_login)）。

このリポジトリは手順 3 で HTTPS で clone したので、SSH でつなぐように変えておきます。

```bash
cd ~/work/dotfiles
git remote set-url origin git@github.com:gawasa29/dotfiles.git
```

つながるか確かめます。`Hi gawasa29!` と出れば大丈夫です。

```bash
ssh -T git@github.com
```

**使う AI CLI にログインする**

契約中・利用中のものだけ実行すれば大丈夫です（`claude` は有料プランまたは API キーが必要です）。

```bash
agy login          # Google Antigravity CLI
claude auth login  # Claude Code
codex login        # OpenAI Codex CLI
grok login         # Grok CLI（Sign in with Grok を選択）
```

**Xcode の初期設定をする**

[1. Xcode](#1-xcode) のダウンロードとインストールが終わってから実行します。

1 行目でコマンドラインツールをこの Xcode に向けて初回起動の準備をし、2 行目でライセンスに同意し、3 行目で iOS のプラットフォームとシミュレータをダウンロードします。

```bash
sudo sh -c 'xcode-select -s /Applications/Xcode.app/Contents/Developer && xcodebuild -runFirstLaunch'
sudo xcodebuild -license
xcodebuild -downloadPlatform iOS
```

#### 各アプリのログイン・同期

- [ ] **Google Chrome** — Google アカウントでサインイン・同期
- [ ] **Tailscale** — 起動して VPN 構成を許可し、ログイン
- [ ] **Obsidian** — サインインして Vault を同期（または開く）
- [ ] **Antigravity** — Google アカウントでサインイン
- [ ] **ChatGPT** — サインイン
- [ ] **Claude** — サインイン
- [ ] **Gemini** — Google アカウントでサインイン
- [ ] **Discord** — サインイン
- [ ] **Linear** — サインイン
- [ ] **Zed** — 必要に応じてサインイン・設定同期

## Brewfile を変えるとき

`Brewfile` は手で編集します。

> [!WARNING]
> `brew bundle dump --force` は使いません。今の Mac に入っているものすべてで `Brewfile` が上書きされます。

よく使うコマンドです。どれも `~/work/dotfiles` で実行します。

| やりたいこと | コマンド |
| --- | --- |
| Brewfile の内容をインストールする | `brew bundle` |
| Brewfile の内容が入っているか確かめる | `brew bundle check` |
| インストール済みのものを最新にする | `brew update && brew upgrade` |

## Mac を初期化するとき

macOS を入れ直さずに、買ったときの状態に戻せます。

- [Mac を消去して工場出荷時の初期設定にリセットする（Apple 公式）](https://support.apple.com/ja-jp/102664)

そのあとは、上の [新しい Mac のセットアップ](#新しい-mac-のセットアップ) を 1 から進めます。
