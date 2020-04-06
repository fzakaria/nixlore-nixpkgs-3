From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone broken
Date: Mon, 06 Apr 2020 16:07:21 +0000
Message-ID: <84488.c609887376@nixpkgs.nixlore.dev>
In-Reply-To: <84488@nixpkgs.nixlore.dev>
References: <84488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84488#issuecomment-609887376
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c yes stable 19.09

nix-shell -p belle-sip is also broken

looks like an issue with a library used by the two packages
