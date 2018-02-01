From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awstats: add tools directory
Date: Thu, 01 Feb 2018 17:24:46 +0000
Message-ID: <34397.c362339735@nixpkgs.nixlore.dev>
In-Reply-To: <34397@nixpkgs.nixlore.dev>
References: <34397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34397#issuecomment-362339735
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92  you raised a good point so I looked at where CentOS and Debian store the tools and the consensus there is to store the tools in `/usr/share/awstats/tools` and the documentation for awstats talks about the tools directory so I have changed the commit to store tools in `$out/share/awstats/tools`.
