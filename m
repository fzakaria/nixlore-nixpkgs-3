From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: refactor extension packaging
Date: Sun, 22 Apr 2018 15:14:37 +0000
Message-ID: <39121.c383388629@nixpkgs.nixlore.dev>
In-Reply-To: <39121@nixpkgs.nixlore.dev>
References: <39121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39121#issuecomment-383388629
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to build this: 

(pass.withExtensions (ext: with ext; [ otp tomb import update ]))

I get:

```
error: value is a partially applied built-in function while a set was expected, at /home/joerg/git/nixpkgs/.review/pr-39121/pkgs/tools/security/pass/default.nix:28:35
(use '--show-trace' to show detailed location information)
```
