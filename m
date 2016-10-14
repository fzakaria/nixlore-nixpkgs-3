From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slic3r gui fails
Date: Fri, 14 Oct 2016 12:26:47 +0000
Message-ID: <19271.c253785882@nixpkgs.nixlore.dev>
In-Reply-To: <19271@nixpkgs.nixlore.dev>
References: <19271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19271#issuecomment-253785882
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I based my modifications on this commit:  45b2a6d88299bb5671e36a4239ec0097bc149fb3

I have the branch here if you want to try: https://github.com/timor/nixpkgs/tree/slic3r-gui

Also, it seems it is not working perfectly: The print surface is not rendered.  This may  be a problem with the graphics drivers though.  As far as I can tell, I am using the free ATI drivers (haven't changed anything in configuration.nix).
