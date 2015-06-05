From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel-config: Enable framebuffer console for BIOS systems & /proc/config.gz for ARM
Date: Fri, 05 Jun 2015 02:25:13 +0000
Message-ID: <8173.c109136166@nixpkgs.nixlore.dev>
In-Reply-To: <8173@nixpkgs.nixlore.dev>
References: <8173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8173#issuecomment-109136166
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, not having the framebuffer built in was largely confusing for efi users and the vesa default seems sane.
