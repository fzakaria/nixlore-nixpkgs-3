From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: python: refreshing virtualenv section for venv
Date: Tue, 14 Jan 2020 17:49:28 +0000
Message-ID: <77569.rc366483086@nixpkgs.nixlore.dev>
In-Reply-To: <77569.patch.d69bfcd0b755@nixpkgs.nixlore.dev>
References: <77569@nixpkgs.nixlore.dev> <77569.patch.d69bfcd0b755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77569#discussion_r366483086
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1067,11 +1074,47 @@ stdenv.mkDerivation {
> [...]
> +  postShellHook = ''
> +    pip install -r requirements.txt
> +  '';
> +
> +}
> +```
> +
> +In case the supplied venvShellHook is insufficient, you can define your own shell hook

may be nice to make a note that the shellhook won't work with python2
