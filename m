From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpg123: 1.25.8 -> 1.25.10
Date: Fri, 09 Mar 2018 09:56:12 +0000
Message-ID: <36623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36623
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- ran `/nix/store/1jxjkns1jaykmbi0ci3rrvbk5ag2ldrf-mpg123-1.25.10/bin/mpg123 --help` got 0 exit code
- ran `/nix/store/1jxjkns1jaykmbi0ci3rrvbk5ag2ldrf-mpg123-1.25.10/bin/mpg123 --version` and found version 1.25.10
- ran `/nix/store/1jxjkns1jaykmbi0ci3rrvbk5ag2ldrf-mpg123-1.25.10/bin/mpg123 --help` and found version 1.25.10
- ran `/nix/store/1jxjkns1jaykmbi0ci3rrvbk5ag2ldrf-mpg123-1.25.10/bin/out123 --help` got 0 exit code
- ran `/nix/store/1jxjkns1jaykmbi0ci3rrvbk5ag2ldrf-mpg123-1.25.10/bin/out123 --version` and found version 1.25.10
- ran `/nix/store/1jxjkns1jaykmbi0ci3rrvbk5ag2ldrf-mpg123-1.25.10/bin/out123 --help` and found version 1.25.10
- ran `/nix/store/1jxjkns1jaykmbi0ci3rrvbk5ag2ldrf-mpg123-1.25.10/bin/mpg123-id3dump -h` got 0 exit code
- ran `/nix/store/1jxjkns1jaykmbi0ci3rrvbk5ag2ldrf-mpg123-1.25.10/bin/mpg123-id3dump --help` got 0 exit code
- ran `/nix/store/1jxjkns1jaykmbi0ci3rrvbk5ag2ldrf-mpg123-1.25.10/bin/mpg123-id3dump help` got 0 exit code
- ran `/nix/store/1jxjkns1jaykmbi0ci3rrvbk5ag2ldrf-mpg123-1.25.10/bin/mpg123-id3dump -h` and found version 1.25.10
- ran `/nix/store/1jxjkns1jaykmbi0ci3rrvbk5ag2ldrf-mpg123-1.25.10/bin/mpg123-id3dump --help` and found version 1.25.10
- ran `/nix/store/1jxjkns1jaykmbi0ci3rrvbk5ag2ldrf-mpg123-1.25.10/bin/mpg123-strip -h` got 0 exit code
- ran `/nix/store/1jxjkns1jaykmbi0ci3rrvbk5ag2ldrf-mpg123-1.25.10/bin/mpg123-strip --help` got 0 exit code
- ran `/nix/store/1jxjkns1jaykmbi0ci3rrvbk5ag2ldrf-mpg123-1.25.10/bin/mpg123-strip -h` and found version 1.25.10
- ran `/nix/store/1jxjkns1jaykmbi0ci3rrvbk5ag2ldrf-mpg123-1.25.10/bin/mpg123-strip --help` and found version 1.25.10
- found 1.25.10 with grep in /nix/store/1jxjkns1jaykmbi0ci3rrvbk5ag2ldrf-mpg123-1.25.10
- found 1.25.10 in filename of file in /nix/store/1jxjkns1jaykmbi0ci3rrvbk5ag2ldrf-mpg123-1.25.10

cc @ftrvxmtrx

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36623
base-commit: c69d8bf5e606915820b30d6db8fa9dfa39766f67
