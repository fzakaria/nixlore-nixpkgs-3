From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_{5_1,testing}: fix bug null pointer dereference
Date: Wed, 05 Jun 2019 20:04:26 +0000
Message-ID: <62737.rc290910834@nixpkgs.nixlore.dev>
In-Reply-To: <62737.rc290908258@nixpkgs.nixlore.dev>
References: <62737@nixpkgs.nixlore.dev> <62737.rc290908258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62737#discussion_r290910834
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/bug-null-pointer-dereference.patch b/pkgs/os-specific/linux/kernel/bug-null-pointer-dereference.patch
> @@ -0,0 +1,13 @@
> +diff --git a/mm/compaction.c b/mm/compaction.c

Updated. With fetchpatch not working.
