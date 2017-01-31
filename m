From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor NVidia drivers
Date: Tue, 31 Jan 2017 19:59:06 +0000
Message-ID: <22304.c276474450@nixpkgs.nixlore.dev>
In-Reply-To: <22304@nixpkgs.nixlore.dev>
References: <22304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22304#issuecomment-276474450
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar: [my older libglvnd WIP](https://github.com/vcunat/nixpkgs/commits/p/libGL) if you find some useful bits... but I expect most work will be in finishing the details, especially if we were to implement putting the C symbols into a separate linker namespace.
