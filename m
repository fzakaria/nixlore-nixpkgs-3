From: "wdanilo" <wdanilo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild does not warns about error while local pkg repository does not exist
Date: Sat, 25 Jan 2014 15:53:35 +0000
Message-ID: <1593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1593
X-GitHub-Login: wdanilo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, there is a bug in `nixos-rebuild` command. If we run:
`nixos-rebuild switch -I nixpkgs=./my_nixpkgs`

and there is no `my_nixpkgs` directory, there is no warning nor an error generated, which can cause some confusion. Such important thing should generate an error.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1593
