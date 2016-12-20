From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox: 15.4.22 -> 16.4.29
Date: Tue, 20 Dec 2016 13:31:01 +0000
Message-ID: <21290.c268243333@nixpkgs.nixlore.dev>
In-Reply-To: <21290@nixpkgs.nixlore.dev>
References: <21290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21290#issuecomment-268243333
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree, I think the synopsis is appropriate given how little information upstream provides. Dropbox upstream makes frequent but irregular releases with the changelog, "Dropbox regularly updates its desktop client" and then the old version promptly stops working. To be quite honest, I would suggest we bar projects without changelogs from Nixpkgs in the interest of security, but I need this crap for work.
