From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libreswan: use /etc/ipsec.conf as config
Date: Sat, 10 Aug 2019 10:11:19 +0000
Message-ID: <48029.c520136852@nixpkgs.nixlore.dev>
In-Reply-To: <48029@nixpkgs.nixlore.dev>
References: <48029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48029#issuecomment-520136852
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend to hold this PR back until libreswan is updated. Version 3.18, which is in nixpkgs, is from Jul 27, 2016. The most recent version is 3.29. When the problem still exists after the update we can merge this PR. 

Note that there is also a [CVE](https://libreswan.org/security/) out for pre 3.28 versions.
