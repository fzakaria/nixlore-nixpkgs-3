From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: fix tmpfiles path
Date: Wed, 19 Sep 2018 13:55:04 +0000
Message-ID: <46886.c422813066@nixpkgs.nixlore.dev>
In-Reply-To: <46886@nixpkgs.nixlore.dev>
References: <46886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46886#issuecomment-422813066
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to #46734 . cc @worldofpeace.  `/var/run` is symlinked to `/run` anyway, but we should get rid of the annoying warning.
