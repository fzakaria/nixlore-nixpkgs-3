From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomacro: 2.7-unstable-2024-01-07 -> 2.7-unstable-2026-12-13
Date: Wed, 09 Dec 2026 02:05:48 +0000
Message-ID: <532222.rc4850579885@nixpkgs.nixlore.dev>
In-Reply-To: <532222.patch.ec5b5a99cc85@nixpkgs.nixlore.dev>
References: <532222@nixpkgs.nixlore.dev> <532222.patch.ec5b5a99cc85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532222#discussion_r4850579885
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209020548.BqsXfqHba4eZRuQbNuGLPbiQ3PQxmMXX4eJT0gcZQG8@z>

> diff --git a/pkgs/by-name/go/gomacro/package.nix b/pkgs/by-name/go/gomacro/package.nix
> @@ -15,7 +15,26 @@ buildGoModule {
>      hash = "sha256-16u3eByFmnY12M2CEhSJKLIT0KP9nbvTv+BnqWwNTcg=";

```suggestion
rev = "0df6c0cd20af13f83b0203c64a16ba08dda38c02";
hash = "sha256-YGEknuT9OWuUudm6ZecPid5yvkW0mf/uJLQ1indZcv8=";
```
