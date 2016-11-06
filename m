From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unbreak finding gstreamer plugins in $NIX_PROFILES
Date: Sun, 06 Nov 2016 13:05:37 +0000
Message-ID: <20207.c258679692@nixpkgs.nixlore.dev>
In-Reply-To: <20207@nixpkgs.nixlore.dev>
References: <20207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20207#issuecomment-258679692
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

He just refactored and fixed some issues; it was @ttuegel who split gstreamer and started moving binaries to `$dev` 6a64edfa.
