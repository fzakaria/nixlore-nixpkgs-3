From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Package scuttlebot
Date: Wed, 24 Oct 2018 15:42:00 +0000
Message-ID: <43661.c432711609@nixpkgs.nixlore.dev>
In-Reply-To: <43661@nixpkgs.nixlore.dev>
References: <43661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43661#issuecomment-432711609
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know very little about node packaging, but the merge conflict might have been caused by another change to node packages being merged while you were working on this. Have you tried running `generate.sh` again after rebasing your changes on current master?
