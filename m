From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Fri, 05 Oct 2018 07:14:05 +0000
Message-ID: <47764.c427268681@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-427268681
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great - I'm (hopefully) going to try this out over the weekend. Instead of overriding the various packages, can't we use a wrapper derivation instead that consists of vanilla upstream + whatever additional layouts you want?
