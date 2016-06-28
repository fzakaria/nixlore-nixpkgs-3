From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] travis: split build into matrix of 3
Date: Tue, 28 Jun 2016 15:16:52 +0000
Message-ID: <16563.c229081679@nixpkgs.nixlore.dev>
In-Reply-To: <16563@nixpkgs.nixlore.dev>
References: <16563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16563#issuecomment-229081679
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe nix-shell uses the cloned nixpkgs somehow? Maybe it tries the current dir first?
