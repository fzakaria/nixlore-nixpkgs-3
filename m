From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: set VISUAL along with EDITOR
Date: Sun, 04 Feb 2018 09:20:38 +0000
Message-ID: <34570.c362892925@nixpkgs.nixlore.dev>
In-Reply-To: <34570@nixpkgs.nixlore.dev>
References: <34570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34570#issuecomment-362892925
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @rnhmjoj . Thanks, but this is unlikely to fix #34467 because it's using the same method to set `VISUAL` as is used to set `EDITOR`. And the reporter notes that his `EDITOR` variable is not set.
