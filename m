From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libinput update
Date: Mon, 16 Oct 2017 10:00:49 +0000
Message-ID: <29784.c336839937@nixpkgs.nixlore.dev>
In-Reply-To: <29784@nixpkgs.nixlore.dev>
References: <29784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29784#issuecomment-336839937
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it doesn't even [build](https://hydra.nixos.org/build/62623979).  That makes me wonder how much testing it has received.

It's blocking channel tests, and we haven't had update for ~9 days now, so reverted for now: 88b853eb80e.
