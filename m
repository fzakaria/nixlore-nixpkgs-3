From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: Skopeo pulls images by digest
Date: Fri, 06 Apr 2018 06:49:16 +0000
Message-ID: <38371.c379164265@nixpkgs.nixlore.dev>
In-Reply-To: <38371@nixpkgs.nixlore.dev>
References: <38371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38371#issuecomment-379164265
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch I've tryied to handle both tag and digest ID but I think pulling images by both tag and digest is too confusing. Moreover, it seems more Nix compliant to pull by digest which are immutable.
So, I pushed a new patch set where we can only pull by digest. What do you think about this?
