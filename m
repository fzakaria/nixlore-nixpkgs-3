From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xflux-gui: init at 1.1.1
Date: Sun, 22 May 2016 05:46:09 +0000
Message-ID: <15610.c220815624@nixpkgs.nixlore.dev>
In-Reply-To: <15610@nixpkgs.nixlore.dev>
References: <15610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15610#issuecomment-220815624
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GUI output will end up with a reference to the unfree `xflux`, thus it would be illegal to redistribute the resulting closure (assuming it's illegal to redistribute `xflux` itself). Is it feasible to allow the GUI to resolve the `xflux` command from `PATH` instead?
