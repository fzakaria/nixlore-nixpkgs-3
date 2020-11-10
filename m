From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken GCE webui SSH access
Date: Tue, 10 Nov 2020 15:23:12 +0000
Message-ID: <38621.c724772563@nixpkgs.nixlore.dev>
In-Reply-To: <38621@nixpkgs.nixlore.dev>
References: <38621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38621#issuecomment-724772563
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I found in the [19.03 release notes](https://github.com/NixOS/nixpkgs/blob/b1178783876f51864f03f68eb89e9e93656bc57b/nixos/doc/manual/release-notes/rl-1903.xml#L98) that GCE image is now set up for [Google OSLogin](https://cloud.google.com/compute/docs/instances/managing-instance-access).

This worked for me out of the box.

I updated the [NixOS GCE Wiki Page](https://nixos.wiki/wiki/Install_NixOS_on_GCE) to reflect this.

Recommend closing this issue.
