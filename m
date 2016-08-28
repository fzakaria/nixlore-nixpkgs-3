From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Sun, 28 Aug 2016 17:03:00 +0000
Message-ID: <12895.c242985888@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-242985888
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests looked pretty good but the Golang ecosystem was broken by the `binutils` version bump in 0c12ae5. Was fixed by 6eb4014.

If there are no objections (cc @edolstra) _AND_ the latest eval looks clean (http://hydra.nixos.org/build/39336299#tabs-constituents), I will merge `staging` tomorrow.
