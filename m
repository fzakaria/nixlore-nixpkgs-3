From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka: 1.4.3 -> 2.3.0
Date: Sun, 15 Sep 2019 15:39:46 +0000
Message-ID: <68820.rc324468969@nixpkgs.nixlore.dev>
In-Reply-To: <68820.patch.41b98797aeed@nixpkgs.nixlore.dev>
References: <68820@nixpkgs.nixlore.dev> <68820.patch.41b98797aeed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68820#discussion_r324468969
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/package-lock.json b/pkgs/data/fonts/iosevka/package-lock.json
> @@ -1,62 +1,286 @@
>  {

I noticed this file got much larger. This is the only `package-lock.json` file in Nixpkgs; what are other Node packages doing to avoid this?
