From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_attribute_=E2=80=98dfVersion=E2=80=99_missing_while_evaluat?= =?utf-8?q?ing_dwarf=5Ffortress?=
Date: Thu, 31 Mar 2016 13:56:45 +0000
Message-ID: <13985.c203952186@nixpkgs.nixlore.dev>
In-Reply-To: <13985@nixpkgs.nixlore.dev>
References: <13985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13985#issuecomment-203952186
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, let's test this:
1. Make a local checkout of `nixpkgs` (master or unstable) to, say, `/foo/nixpkgs`
2. `nix-env -i dwarf-fortress -f /foo/nixpkgs`
3. `nix-env -i dwarf-fortress -f /home/regnat/.nix-defexpr/local/`
4. `nix-env -i dwarf-fortress`
