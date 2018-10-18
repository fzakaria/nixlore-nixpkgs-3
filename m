From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MCFM: init at 8.2
Date: Thu, 18 Oct 2018 21:10:35 +0000
Message-ID: <48674.rc226466864@nixpkgs.nixlore.dev>
In-Reply-To: <48674.rc226416583@nixpkgs.nixlore.dev>
References: <48674@nixpkgs.nixlore.dev> <48674.rc226416583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48674#discussion_r226466864
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/lhapdf/join.patch b/pkgs/development/libraries/physics/lhapdf/join.patch
> @@ -0,0 +1,12 @@
> +diff --git a/include/LHAPDF/Utils.h b/include/LHAPDF/Utils.h

Could you add a link to the archives to the comment in the `patches` attribute?
