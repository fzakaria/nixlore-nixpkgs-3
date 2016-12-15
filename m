From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 13
Date: Thu, 15 Dec 2016 16:01:58 +0000
Message-ID: <21142.c267365133@nixpkgs.nixlore.dev>
In-Reply-To: <21142@nixpkgs.nixlore.dev>
References: <21142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21142#issuecomment-267365133
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think atomic-openshift refers to the package [`openshift`](https://github.com/NixOS/nixpkgs/blob/86ea23008b007c91a1b2f585072a073f0a0ad339/pkgs/applications/networking/cluster/openshift/default.nix). RHC is the old (OpenShiftv2) client utility. This is completly different from  `openshift` (OpenShift v3, aka OpenShift Container Platform).

As there is a version [1.3.2](https://github.com/openshift/origin/releases/tag/v1.3.2) available I think this would be the component to update.
