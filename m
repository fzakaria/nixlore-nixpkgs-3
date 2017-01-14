From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 14 Jan 2017 20:59:20 +0000
Message-ID: <21243.rc96124481@nixpkgs.nixlore.dev>
In-Reply-To: <21243.rc96120134@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.rc96120134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96124481
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -0,0 +1,99 @@
> [...]
> +to bind the dependencies of all packages.</para>
> +
> +
> +
> +<section xml:id="sec-overlays-install">
> +<title>Installing Overlays</title>
> +
> +<para>The set of overlays are looked for in the following order, only the

I would split this into two sentences between `order` and `only`.
