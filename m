From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add option to display git revision to nixos-version
Date: Wed, 18 Feb 2015 04:17:23 +0000
Message-ID: <5704.c74809173@nixpkgs.nixlore.dev>
In-Reply-To: <5704@nixpkgs.nixlore.dev>
References: <5704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5704#issuecomment-74809173
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric that doesn't actually work. The change isn't picked up. I have a feeling that this should not be happening. Even if there is no hash to `nixos-version.sh`, the arguments to `makeProg` are modified ...
