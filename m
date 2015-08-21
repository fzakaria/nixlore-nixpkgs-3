From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NAR_info_file_'xxx'_is_signed_by_unknown_key_=E2=80=98hydra?= =?utf-8?q?.nixos.org-1=E2=80=99;_ignoring?=
Date: Fri, 21 Aug 2015 22:30:29 +0000
Message-ID: <9129.c133580024@nixpkgs.nixlore.dev>
In-Reply-To: <9129@nixpkgs.nixlore.dev>
References: <9129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9129#issuecomment-133580024
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the announcement from the mailing list: http://lists.science.uu.nl/pipermail/nix-dev/2015-April/016834.html

If you like living dangerously, you can alternatively add this to your `configuration.nix`:

```
nix.requireSignedBinaryCaches = false;
```
