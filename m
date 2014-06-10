From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Stdenv updates
Date: Tue, 10 Jun 2014 18:06:25 +0000
Message-ID: <2798.c45649970@nixpkgs.nixlore.dev>
In-Reply-To: <2798@nixpkgs.nixlore.dev>
References: <2798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2798#issuecomment-45649970
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would merge right now, but Hydra is providing little feedback (again):
- there's over 5k darwin jobs in queue from this branch, as the machine has been very overloaded lately;
- over 8k jobs got aborted, because kyle was out-of-disk and killing jobs _for several hours_ today. Since aborted jobs don't get restarted until I commit something in the branch (no idea why), those machines are just idling. I'll just merge master into the branch again to work around that.
