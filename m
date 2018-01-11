From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stumpwm: Work around dependency load errors during build
Date: Thu, 11 Jan 2018 08:32:59 +0000
Message-ID: <33734.c356862521@nixpkgs.nixlore.dev>
In-Reply-To: <33734@nixpkgs.nixlore.dev>
References: <33734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33734#issuecomment-356862521
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I wonder if the best way is just to remove stand-alone `stumpwm` and 
replace it with `lispPackages.stumpwm`…
