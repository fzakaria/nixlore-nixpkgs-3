From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: enable charon-systemd
Date: Sat, 14 Jan 2017 09:20:43 +0000
Message-ID: <21872.c272612593@nixpkgs.nixlore.dev>
In-Reply-To: <21872@nixpkgs.nixlore.dev>
References: <21872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21872#issuecomment-272612593
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ip1981 it appears StrongSwan-5.2.0 started recommending swanctl and the vici plugin. See the second and third point in the release notes:

https://wiki.strongswan.org/versions/52

With regards to the PR do note that the existing StrongSwan tools and NixOS module are unaffected by this commit. The only thing this commit does is fixing the broken `swanctl` tool and adding the `charon-systemd` binary. 

It should be safe to merge.
