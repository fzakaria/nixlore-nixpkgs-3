From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Hash-slinger: init at 2.7.0
Date: Mon, 01 Aug 2016 08:04:32 +0000
Message-ID: <17323.c236514830@nixpkgs.nixlore.dev>
In-Reply-To: <17323@nixpkgs.nixlore.dev>
References: <17323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17323#issuecomment-236514830
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: python was referenced as a function as well in the installPhase, which I just repaired. Instead of 
${python.sitePackages} 
it should be:
${pythonPackages.python.sitePackages}
