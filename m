From: "michelk" <michelk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] qgis: update to 2.8.0
Date: Fri, 27 Feb 2015 07:48:05 +0000
Message-ID: <6535.c76351797@nixpkgs.nixlore.dev>
In-Reply-To: <6535@nixpkgs.nixlore.dev>
References: <6535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6535#issuecomment-76351797
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm: On NixOS I won't get the python error, only on debian/nixpkgs. 

I also just saw that in `qscintilla` we need the python bindings for the processing plugin.
