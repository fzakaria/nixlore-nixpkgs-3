From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated in 2 weeks
Date: Mon, 28 Dec 2015 22:23:45 +0000
Message-ID: <11865.c167669136@nixpkgs.nixlore.dev>
In-Reply-To: <11865@nixpkgs.nixlore.dev>
References: <11865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11865#issuecomment-167669136
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the 9p tweaks are causing the test breakage, since they're quite broken on 15.09 as well: http://hydra.nixos.org/job/nixos/release-15.09/tested#tabs-constituents, and those changes weren't cherry-picked there.
