From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ssh config in nova image
Date: Sat, 07 Oct 2017 12:22:09 +0000
Message-ID: <30182.c334931370@nixpkgs.nixlore.dev>
In-Reply-To: <30182@nixpkgs.nixlore.dev>
References: <30182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30182#issuecomment-334931370
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 except if I misunderstood something, with this commit, the ssh root authentication is only allowed with a key. So, it seems this is what you're wanting.
