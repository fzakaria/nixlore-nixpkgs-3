From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Spock-api-ghcjs_doesn=E2=80=99t_find_ghcjs-base?=
Date: Tue, 20 Sep 2016 14:01:02 +0000
Message-ID: <18789.c248309809@nixpkgs.nixlore.dev>
In-Reply-To: <18789@nixpkgs.nixlore.dev>
References: <18789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18789#issuecomment-248309809
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I just saw that the last line sets `ghcjs-base = null`, which would explain where the missing package comes from. But when you remove it, the error changes to

```
error: attribute ‘ghcjs’ missing, at …/nixpkgs/pkgs/development/haskell-modules/configuration-ghcjs.nix:133:16
```
