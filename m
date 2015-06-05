From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X won't start with Nvidia or Nouveau drivers on GTX 860M
Date: Fri, 05 Jun 2015 06:43:51 +0000
Message-ID: <7696.c109178556@nixpkgs.nixlore.dev>
In-Reply-To: <7696@nixpkgs.nixlore.dev>
References: <7696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7696#issuecomment-109178556
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this is related to you having actually two usable GPUs &ndash; one in CPU and another discrete one. It might at least start X if you use `videoDrivers = [ "intel" ];` instead.

I have no experience with that and I don't see any documentation even on our wiki. Maybe authors know: @coreyoconnor, @ktosiek.
