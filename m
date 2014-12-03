From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/generate-config: Don't generate swap devices
Date: Wed, 03 Dec 2014 07:51:08 +0000
Message-ID: <5202.c65367245@nixpkgs.nixlore.dev>
In-Reply-To: <5202@nixpkgs.nixlore.dev>
References: <5202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5202#issuecomment-65367245
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat No, this will not prevent users from booting their system as the swap target is not a required dependency of anything. However, disabling the fstab generation is probably a meaningful precaution in the interim. I don't really see this as too much of a blocker for release as long as we add the upstream patch when it gets created.
