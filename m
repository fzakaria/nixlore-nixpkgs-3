From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.architecture: fix sandbox build
Date: Sun, 17 Feb 2019 09:15:25 +0000
Message-ID: <55784.c464432542@nixpkgs.nixlore.dev>
In-Reply-To: <55784@nixpkgs.nixlore.dev>
References: <55784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55784#issuecomment-464432542
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7: I assume it's unlikely to cause much breakage, so let me revert it on master and leave on staging-next.  There's a mass darwin rebuild to do on staging-next anyway, due to unzip security fix.
