From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ssh config in nova image
Date: Sat, 07 Oct 2017 13:46:58 +0000
Message-ID: <30182.c334936233@nixpkgs.nixlore.dev>
In-Reply-To: <30182@nixpkgs.nixlore.dev>
References: <30182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30182#issuecomment-334936233
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 arf, my bad. In fact this patch is not required. Sorry.
I was building the nova image with a wrong nixpkgs tree: a older one that didn't have the `prohibit-password` ssh option yet...
