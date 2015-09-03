From: "michelk" <michelk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: fix standalone python programs
Date: Thu, 03 Sep 2015 13:41:30 +0000
Message-ID: <9423.c137449522@nixpkgs.nixlore.dev>
In-Reply-To: <9423@nixpkgs.nixlore.dev>
References: <9423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9423#issuecomment-137449522
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using some plug-ins, but when they were failing (eg. missing python-dependency), I got an error and the plugin was automatically disabled, but QGIS was running correctly. 

I never used nixpkgs-QGIS in production, since previously there was a [mismatch between compiled and running libpng](http://article.gmane.org/gmane.linux.distributions.nixos/14819/match=qgis); therefor I always used the debian-QGIS.
