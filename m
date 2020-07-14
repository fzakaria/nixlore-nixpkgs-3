From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncserver: remove pkgs/module/dependencies
Date: Tue, 14 Jul 2020 17:04:01 +0000
Message-ID: <74725.c658298693@nixpkgs.nixlore.dev>
In-Reply-To: <74725@nixpkgs.nixlore.dev>
References: <74725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74725#issuecomment-658298693
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to make it build by rolling back a bunch of python module versions, but I hit https://github.com/NixOS/nixpkgs/issues/71824 that I have no clue how to fix. I'm ok with removing syncserver altogether, and waiting for the new rust implementation to be usable :(
