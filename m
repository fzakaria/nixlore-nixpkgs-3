From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update-source: 0.5.0 -> 0.6.3
Date: Wed, 20 Jun 2018 07:52:44 +0000
Message-ID: <42220.c398658145@nixpkgs.nixlore.dev>
In-Reply-To: <42220@nixpkgs.nixlore.dev>
References: <42220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42220#issuecomment-398658145
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not easily - this field is written by a script (note the updateScript
attribute)

On Tue., 19 Jun. 2018, 11:04 pm Jörg Thalheim, <notifications@github.com>
wrote:

> *@Mic92* commented on this pull request.
> ------------------------------
>
> In pkgs/tools/package-management/nix-update-source/default.nix
> <https://github.com/NixOS/nixpkgs/pull/42220#discussion_r196413901>:
>
> >    name = "nix-update-source-${version}";
>    src = fetchFromGitHub {
>      owner = "timbertson";
>      repo = "nix-update-source";
> -    rev = "version-0.5.0";
> -    sha256 = "13icwk249frddsmn9albasikwp8asmgvp3jf9xj9adzh63wzh1i7";
> +    rev = "version-0.6.3";
>
> Can you make this a variable? rev = "version-${version}";?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/42220#pullrequestreview-129959696>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAA3XB5GcZ89Z48dNgUzYaeW6QVl4L5zks5t-PbJgaJpZM4UtOc0>
> .
>
