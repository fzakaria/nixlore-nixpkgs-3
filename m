From: "scubed2" <scubed2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxengine-evo: init at 2.6.4
Date: Wed, 17 Jul 2019 04:42:35 +0000
Message-ID: <64408.c512099562@nixpkgs.nixlore.dev>
In-Reply-To: <64408@nixpkgs.nixlore.dev>
References: <64408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64408#issuecomment-512099562
X-GitHub-Login: scubed2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed it to use fetchpatch from the github commits of the upstream changes.  So, hopefully it should be good now.

For my own curiosity, how different is it to have the patch locally vs. using fetchpatch?
