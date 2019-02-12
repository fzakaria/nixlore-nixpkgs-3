From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Tue, 12 Feb 2019 16:07:17 +0000
Message-ID: <45670.c462820442@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-462820442
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MasseGuillaume Yeah, i did the same thing with hosts. I ran into the same issue with certmgr when iterating on settings. It's possible some TLS connections are being refused because the issued certs are with older IPs, domain names, etc - hence, my question about re-issuing. I'm doing all this with NixOps, so i end up destroy/creating a lot.
