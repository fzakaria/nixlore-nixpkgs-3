From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim segfaults when executing python command
Date: Wed, 24 Dec 2014 16:35:18 +0000
Message-ID: <5457.c68062538@nixpkgs.nixlore.dev>
In-Reply-To: <5457@nixpkgs.nixlore.dev>
References: <5457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5457#issuecomment-68062538
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the vim-nox patch/source is causing it. Feel free to update it
