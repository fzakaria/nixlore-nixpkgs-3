From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird + Enigmail not able to interact with gpg-agent because of pinentry - KDE plasma
Date: Tue, 05 Nov 2019 16:53:59 +0000
Message-ID: <72839.c549910308@nixpkgs.nixlore.dev>
In-Reply-To: <72839@nixpkgs.nixlore.dev>
References: <72839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72839#issuecomment-549910308
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding ```programs.gnupg.agent.enable = true;``` did the trick, thanks.
