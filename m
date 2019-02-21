From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhandy: 0.0.7 -> 0.0.8
Date: Thu, 21 Feb 2019 23:51:47 +0000
Message-ID: <55980.c466216723@nixpkgs.nixlore.dev>
In-Reply-To: <55980@nixpkgs.nixlore.dev>
References: <55980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55980#issuecomment-466216723
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * Add -s -noreset to xvfb-run calls.     Xvfb will close when the last client exists, which may be the cause of     sporadic test failures. Add -s -noreset to the command line to prevent     this from happening
> 
> Think we'll have to add `-noreset` then.

Actually, I don't think hydra has ever had a problem with the tests.
