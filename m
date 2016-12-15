From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mk wrapper fixes
Date: Thu, 15 Dec 2016 21:33:58 +0000
Message-ID: <19328.rc92704669@nixpkgs.nixlore.dev>
In-Reply-To: <19328.rc82507358@nixpkgs.nixlore.dev>
References: <19328@nixpkgs.nixlore.dev> <19328.rc82507358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19328#discussion_r92704669
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -1,8 +1,28 @@
> +# construct an executable file that wraps the actual executable

@vcunat @fpletz @FRidh I’d like to merge this, but first this issue should be resolved. What are your thoughts?
