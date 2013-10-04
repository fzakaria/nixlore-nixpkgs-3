From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libbitcoin 1.0.10
Date: Fri, 04 Oct 2013 21:31:45 +0000
Message-ID: <964.c25731508@nixpkgs.nixlore.dev>
In-Reply-To: <964@nixpkgs.nixlore.dev>
References: <964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/964#issuecomment-25731508
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's worth the bother, it would be probably the best way to patch the code that does the finding (and hardcode the path there on build-time). I see no easier way.
