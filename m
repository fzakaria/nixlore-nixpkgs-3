From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures: 19.03 edition
Date: Fri, 15 Mar 2019 15:37:17 +0000
Message-ID: <56826.c473334156@nixpkgs.nixlore.dev>
In-Reply-To: <56826@nixpkgs.nixlore.dev>
References: <56826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56826#issuecomment-473334156
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann @samueldr instructions above say

> Create a PR containing the fix against the release-19.03 branch (or staging-19.03 if it causes a mass rebuild) 

I thought our usual practice was to apply fixes to master first and backport them - at least if it's broken on master as well. Looks like most people still do it that way. 
Has the recommended workflow changed for this release? If not, I suggest to clarify the instructions.

(Asking this because I just realized I merged a PR that followed the above instruction, and now I have to "forward-port" it to master)
