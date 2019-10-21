From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bcachefs: update 10
Date: Mon, 21 Oct 2019 12:42:34 +0000
Message-ID: <71481.c544496688@nixpkgs.nixlore.dev>
In-Reply-To: <71481@nixpkgs.nixlore.dev>
References: <71481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71481#issuecomment-544496688
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no actual "motivation" to say, I namely just check the bcachefs-tool repository for updates before manually generating a patch for the kernel I wish to use it on (upstream uses 5.0) and since it's along the way, I just update the nix expressions as well. So for building, at least for the current revision, I've built it upon `linux_latest` and `linux_testing`. `bcachefs-tools` is rebuilt as I have it as a package in `environment.systemPackages` but since I don't explicitly build `linux_testing_bcachefs` I don't check the boxes.
