From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sun, 18 Mar 2018 20:14:28 +0000
Message-ID: <36927.c374040773@nixpkgs.nixlore.dev>
In-Reply-To: <36927@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#issuecomment-374040773
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I won't use them for now. I added them initially so you can do renaming etc.
They can still be handy if you want to know which command failed in your `postHook` or if you want to not prune if some path wasn't mounted but still create the archive or ...
Do you think they should be removed until someone has a need for them?
