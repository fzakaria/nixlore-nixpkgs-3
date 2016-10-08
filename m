From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mk wrapper fixes
Date: Sat, 08 Oct 2016 21:32:22 +0000
Message-ID: <19328.rc82510188@nixpkgs.nixlore.dev>
In-Reply-To: <19328.rc82507358@nixpkgs.nixlore.dev>
References: <19328@nixpkgs.nixlore.dev> <19328.rc82507358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19328#discussion_r82510188
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -1,8 +1,28 @@
> +# construct an executable file that wraps the actual executable

You can bundle changes like this up with other mass rebuilds and you can change the documentation when something in the implementation changes (like it does here)
