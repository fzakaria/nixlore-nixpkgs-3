From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Black screen after opening the lid when VirtualBox is installed
Date: Thu, 30 Jun 2016 10:45:21 +0000
Message-ID: <16609.c229624617@nixpkgs.nixlore.dev>
In-Reply-To: <16609@nixpkgs.nixlore.dev>
References: <16609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16609#issuecomment-229624617
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting the same behaviour on my XPS13 when closing the lid but it doesn't depend on virtualbox being installed. Some times the computer just goes in frenzy mode and heats like crazy.

My bet is that if you look at the journal you will find some kernel backtraces in there.
