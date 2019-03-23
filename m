From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/python: cleanup examples, references
Date: Sat, 23 Mar 2019 08:21:46 +0000
Message-ID: <58160.rc268386816@nixpkgs.nixlore.dev>
In-Reply-To: <58160.rc268386695@nixpkgs.nixlore.dev>
References: <58160@nixpkgs.nixlore.dev> <58160.rc268386695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58160#discussion_r268386816
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -280,30 +280,29 @@ order to build [`datashape`](https://github.com/blaze/datashape).
>  ```nix
>  { # ...

Correct, not anymore. They existed because the examples represented attributes in an attribute set.
That is one thing that should be checked, what do the examples here represent.
