From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Sat, 02 Sep 2017 11:57:47 +0000
Message-ID: <25426.c326739870@nixpkgs.nixlore.dev>
In-Reply-To: <25426@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#issuecomment-326739870
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is left are nixos tests running kubernetes e2e functional test suite for different setups(single node, multinode,...). @matejc is working on that. After that we have complete and tested kubernetes integration in nixos.

Should i mention that we are the only ones that can do offline deploy of kubernetes, even addons, meaning we can deploy without docker registry and reliance on Google docker registries, and are only ones actually verifying hashes of third party(Google) docker images.
