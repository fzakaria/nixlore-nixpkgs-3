From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Supertab (vim plugin) is broken in NixOS 17.03
Date: Tue, 28 Mar 2017 20:10:30 +0000
Message-ID: <24336.c289889335@nixpkgs.nixlore.dev>
In-Reply-To: <24336@nixpkgs.nixlore.dev>
References: <24336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24336#issuecomment-289889335
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was a bit more work than I thought, since I also had to upgrade ycmd, but #24417 should fix things for you.  (I don't use youcompleteme, so I couldn't do a full test, but it appeared to start up fine...)
