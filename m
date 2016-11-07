From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mk wrapper fixes
Date: Mon, 07 Nov 2016 12:01:18 +0000
Message-ID: <19328.rc86761978@nixpkgs.nixlore.dev>
In-Reply-To: <19328.rc82507358@nixpkgs.nixlore.dev>
References: <19328@nixpkgs.nixlore.dev> <19328.rc82507358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19328#discussion_r86761978
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -1,8 +1,28 @@
> +# construct an executable file that wraps the actual executable

Yes, you can. But why would you? If you keep it out, it is also much easier to include it in other documentation, like the manual.
