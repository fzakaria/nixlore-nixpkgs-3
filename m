From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mptcp kernel updates
Date: Tue, 25 Jun 2019 01:15:26 +0000
Message-ID: <63713.c505238348@nixpkgs.nixlore.dev>
In-Reply-To: <63713@nixpkgs.nixlore.dev>
References: <63713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63713#issuecomment-505238348
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh that's great ! I've wanted to write a test for a long time but I can't get the time.
https://github.com/NixOS/nixpkgs/pull/59342 might force me to. 

curling ttp://amiusingmptcp.de might not be reliable enough as proxies/middleboxes can block MPTCP. That's maybe what happens in your case ? You could check your network with tracebox (a UCL software).
