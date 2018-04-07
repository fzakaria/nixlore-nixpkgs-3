From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: init at 2.0.3.3
Date: Sat, 07 Apr 2018 18:46:25 +0000
Message-ID: <38533.c379490654@nixpkgs.nixlore.dev>
In-Reply-To: <38533@nixpkgs.nixlore.dev>
References: <38533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38533#issuecomment-379490654
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah nice, I'm still not exactly sure how it's supposed to be used, but having duplicati-cli and -server makes much more sense, and the binaries don't segfault so that's good. One last thing from my side: The duplicati package probably should be installed when you have the service enabled: `environment.systemPackages = [ pkgs.duplicati ];`

Otherwise this looks good and ready for merging :)
