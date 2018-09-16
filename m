From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Sun, 16 Sep 2018 19:33:27 +0000
Message-ID: <43833.c421818898@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-421818898
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about this! This has been in the works for a while so I may have forgotten some of the details. I think this is what we were looking at in https://github.com/NixOS/nixpkgs/pull/46542#issuecomment-420414216. A better solution like defaultBuildInputs is probably the way to go.

As for right now, it may make sense to just revert this for the time being just to make your testing easier. I intentionally merged this right after the 18.09 branch just because I expected there to be some  issues and it can take a while for them to all show up. But I don't want it to interfere with the great work on updating the macOS stdenv!
