From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goPackages: make it easier to automate updates
Date: Thu, 10 Mar 2016 20:15:40 +0000
Message-ID: <13819.c195029113@nixpkgs.nixlore.dev>
In-Reply-To: <13819@nixpkgs.nixlore.dev>
References: <13819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13819#issuecomment-195029113
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose that, as an alternative to this PR, I could write my own tool that parses the `go-packages.nix`, computes the new revs and hashes, and then edits the file in place. That would be quite a bit of work, and it would likely be a tool that only I could use (I probably wouldn't open source it, so as not to confuse people), but I suppose it would be the least controversial: whether the packages I update are done by hand or automated, the results would be identical, so as far as anyone is concerned, it would be like I just did the update manually. What I cant do, however, is spend multiple hours each week trying to keep things up to date.
