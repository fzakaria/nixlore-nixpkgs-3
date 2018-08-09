From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astroid: 0.11.1 -> 0.13
Date: Thu, 09 Aug 2018 02:58:38 +0000
Message-ID: <44226.c411620767@nixpkgs.nixlore.dev>
In-Reply-To: <44226@nixpkgs.nixlore.dev>
References: <44226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44226#issuecomment-411620767
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about the crash, I think this one is worth reporting in the astroid repo. 

As for EDITOR, we can make a patch for that, but it won't help with all the arguments it is passing to gvim. If we just switch this to EDITOR, I believe, often times, the end-user will be getting a mail client that can't compose e-mails at all. 

What are the main concerns about using vim by default to support astroid's default configuration? It can be turned off or replaced with a different dependency if the user wishes so.
