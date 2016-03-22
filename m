From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Tue, 22 Mar 2016 16:22:33 +0000
Message-ID: <2079.c199888894@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-199888894
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig I appreciate the update. I will have a cursory look at those test suites to see if there's anything easy to fix.

Where is the device-mapper module that will do the inode/block tagging? Is that part of libblockdev or is it still unwritten?

I still have a very nebulous picture of how it will all fit together. A repository tying them all together would be helpful. To that end, where can I find nixpart commits newer than 3 years ago?

If the answers to most of these questions are going to be self-evident in two weeks or so, I'm fine with waiting. I don't want to distract you from actual progress when its unlikely I'll be able to contribute without the groundwork you're doing anyway.

Thanks for your efforts on what I consider a real killer app for NixOS.
