From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generate /etc/passwd and /etc/group statically
Date: Fri, 08 Nov 2013 10:25:12 +0000
Message-ID: <1076.c28053387@nixpkgs.nixlore.dev>
In-Reply-To: <1076@nixpkgs.nixlore.dev>
References: <1076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1076#issuecomment-28053387
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my experience, the problem with this kind of "intrusive" patch is that it's very hard to judge the consequences until it has been merged. NixOS is far too complex to test all possible configurations beforehand, and only a fraction of NixOS users are going to participate in testing in the first place. Personally, I think the patch should be merged, even if it means that we have to fix some issues afterwards.
