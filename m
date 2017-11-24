From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildStackProject: fails downloading resolver
Date: Fri, 24 Nov 2017 16:40:38 +0000
Message-ID: <32005.c346866278@nixpkgs.nixlore.dev>
In-Reply-To: <32005@nixpkgs.nixlore.dev>
References: <32005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32005#issuecomment-346866278
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Er, actually no. Though I bet Stack's build plan is 100% deterministic, GHC is not. So the libraries Stack builds won't be fixed. Ugh.
