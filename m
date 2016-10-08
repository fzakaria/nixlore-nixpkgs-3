From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mk wrapper fixes
Date: Sat, 08 Oct 2016 18:25:18 +0000
Message-ID: <19328.rc82507358@nixpkgs.nixlore.dev>
In-Reply-To: <19328.patch.5ae18574fcea@nixpkgs.nixlore.dev>
References: <19328@nixpkgs.nixlore.dev> <19328.patch.5ae18574fcea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19328#discussion_r82507358
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -1,8 +1,28 @@
> +# construct an executable file that wraps the actual executable

shouldn't documentation like this be kept outside of the scripts to prevent a mass-rebuild? See https://github.com/NixOS/nixpkgs/pull/16173
