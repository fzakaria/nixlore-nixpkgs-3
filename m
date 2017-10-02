From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] samtools: 1.5.0 -> 1.6.0
Date: Mon, 02 Oct 2017 01:07:01 +0000
Message-ID: <29963.c333420120@nixpkgs.nixlore.dev>
In-Reply-To: <29963@nixpkgs.nixlore.dev>
References: <29963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29963#issuecomment-333420120
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other distros have no other way. From a quick glance it does not seem that samtools need htslib binaries. (Even if they did, the proper solution is a program wrapper that adds htslib to the PATH of the wrapped program, not a propagation of htslib.)
