From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: fix #16641 again, undoing part of 07fc652
Date: Thu, 04 Aug 2016 05:02:05 +0000
Message-ID: <17487.c237453291@nixpkgs.nixlore.dev>
In-Reply-To: <17487@nixpkgs.nixlore.dev>
References: <17487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17487#issuecomment-237453291
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link to original issue: #16641 

Based on the comments, I'm not really sure what the underlying cause is, or how this line fixes it.  In any case, please put a comment above the line in `xserver.nix` saying that this line is necessary to fix issue #16641 with virtualbox.
