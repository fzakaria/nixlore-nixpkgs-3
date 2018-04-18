From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kwin segfaults on trunk
Date: Wed, 18 Apr 2018 13:36:28 +0000
Message-ID: <38752.c382388694@nixpkgs.nixlore.dev>
In-Reply-To: <38752@nixpkgs.nixlore.dev>
References: <38752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38752#issuecomment-382388694
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem indeed seems to be non-nixos-specific, it worked with a newly created user , also removing every KDE specific config file fixed it (although strangely not at first try, I have tried to remove (backup) every file starting with a dot in my home directory and it took several trials, I even removed /var and /tmp , before I got it to work finally.) 

Please comment if it doesn't solve it for you, but I think I can close it here.
