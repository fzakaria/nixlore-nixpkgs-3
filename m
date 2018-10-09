From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tunnel device forwarding (-w) broken in openssh 7.7p1, major issue for NixOps
Date: Tue, 09 Oct 2018 09:26:24 +0000
Message-ID: <48016.c428123800@nixpkgs.nixlore.dev>
In-Reply-To: <48016@nixpkgs.nixlore.dev>
References: <48016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48016#issuecomment-428123800
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix hit the `nixos-18.09` channel, tunnel device forwarding works again.
