From: "andywhite37" <andywhite37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.6.6 -> 0.6.7
Date: Mon, 06 May 2019 15:40:07 +0000
Message-ID: <60769.c489667385@nixpkgs.nixlore.dev>
In-Reply-To: <60769@nixpkgs.nixlore.dev>
References: <60769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60769#issuecomment-489667385
X-GitHub-Login: andywhite37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg - I updated the other sha256, and when I re-ran `nix-build -A rambox` it worked.  Let me know if it's now working for you, and if you have any other tips!  I'm still unsure why it worked for me locally, and not for you, and how best to try re-running the build from scratch.  I suppose it could have worked for me the first time locally if I happened to already have that node_modules path in my /nix/store from a previous install of this app - in that case, maybe it didn't re-download the package and re-check the sha?  Thanks again.
