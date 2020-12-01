From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: bind-9.14.11: 1 advisory
Date: Tue, 01 Dec 2020 06:16:08 +0000
Message-ID: <88270.c736248356@nixpkgs.nixlore.dev>
In-Reply-To: <88270@nixpkgs.nixlore.dev>
References: <88270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88270#issuecomment-736248356
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

20.03 is on 9.14.12
20.09 is on 9.14.12
master is on 9.16.8

This is an ISC dhcpd DoS so I have no idea why NVD is flagging it.  All references from NVD point to dhcpd.

**EVEN IF** nvd is correct the version in master isn't affected (per cpe) 


Closing as FP.
