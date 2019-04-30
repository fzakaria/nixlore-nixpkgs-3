From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway 1.1 and swaybg
Date: Tue, 30 Apr 2019 13:27:35 +0000
Message-ID: <60434.c487951821@nixpkgs.nixlore.dev>
In-Reply-To: <60434@nixpkgs.nixlore.dev>
References: <60434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60434#issuecomment-487951821
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are the advantages of option 2 over 3? Unless I'm missing something aren't programs.sway.extraPackages just added to environment.systemPackages anyway at the moment?
Edit: I'm guessing the advantage is that it could be overriden, and the problem is that people already overriding will just wonder why their background broke
