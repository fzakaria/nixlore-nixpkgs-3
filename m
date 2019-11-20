From: "ilikeavocadoes" <ilikeavocadoes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yadm: add missing dependencies
Date: Wed, 20 Nov 2019 11:54:29 +0000
Message-ID: <73615.c555972109@nixpkgs.nixlore.dev>
In-Reply-To: <73615@nixpkgs.nixlore.dev>
References: <73615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73615#issuecomment-555972109
X-GitHub-Login: ilikeavocadoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think that when installing a package, everything should work by default. Thus, I added also gpg to buildInputs. Also, maybe the Nixpkgs manual needs to have some mention of optional dependencies, even if a full-on policy would be exaggerating?
