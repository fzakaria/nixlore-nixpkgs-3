From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Fri, 14 Apr 2017 16:37:18 +0000
Message-ID: <23026.c294187086@nixpkgs.nixlore.dev>
In-Reply-To: <23026@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#issuecomment-294187086
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a big :+1: on this too (already on the comment). I have been silent on this PR but watching with great anticipation. Like @polynomial I am also delivering NixOS infrastructure (at a different shop now) in AWS and building AMIs is really important for our needs (ASGs). Our problem for increasing adoption for NixOS internally has been the sticking point of the AMI build time. We are also seeing 25+ minute AMI build times on EC2 builders (it's what we have and using physical hardware isn't a feasible option for us right now). This PR would be huge for us also. Thanks again @copumpkin for the hard work and effort. The changes also appear to be fairly well factored given the starting point so I don't think this would introduce any unnecessary complexity to support vastly improved NixOS delivery for cloud providers. :)
