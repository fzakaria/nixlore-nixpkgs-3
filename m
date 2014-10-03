From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Packer 0.7.1
Date: Fri, 03 Oct 2014 08:35:56 +0000
Message-ID: <4171.c57769227@nixpkgs.nixlore.dev>
In-Reply-To: <4171@nixpkgs.nixlore.dev>
References: <4171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4171#issuecomment-57769227
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric I can't reproduce the hash problems locally. I started another travis build, and I get a different hash error message:

> output path '/nix/store/5nhq3dv7r6npfshvmximh13kr7pjqnns-hg-archive' should have r:sha256 hash '0ibrpc6kknzl6a2g2fkxn03mvrd635lcnvf4a9rk1dfrpjbpcixh', instead has '1zi4b8sv00jjipd64fljmq4wh5a7vfbwm2y3c3f6qk2776sj4p2m'

I'm not sure how to investigate that problem. Any idea?
