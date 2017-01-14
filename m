From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 14 Jan 2017 17:04:12 +0000
Message-ID: <21243.rc96120054@nixpkgs.nixlore.dev>
In-Reply-To: <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96120054
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -0,0 +1,99 @@
> +<chapter xmlns="http://docbook.org/ns/docbook"
> +         xmlns:xlink="http://www.w3.org/1999/xlink"
> +         xml:id="chap-overlays">
> +
> +<title>Overlays</title>
> +
> +<para>This chapter describes how to extend and change Nixpkgs content using

nit: `content` is a bit strange here, maybe use `packages` or just remove it
