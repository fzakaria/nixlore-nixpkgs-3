From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monitor.nixos.org is outdated since quite some time
Date: Fri, 22 Apr 2016 15:45:20 +0000
Message-ID: <12703.c213481079@nixpkgs.nixlore.dev>
In-Reply-To: <12703@nixpkgs.nixlore.dev>
References: <12703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12703#issuecomment-213481079
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-monitor uses derivation's meta 
attrs, nor derivation's src meta attrs. 
either way it catches github urls already, 
parses them and grabs tags to analyze 
:) Personally I liked fetchgit days a bit 
more because you could do src = 
fetchgit {url = meta.repositories.git;}
