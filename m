From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: How to package the scripts in contrib/
Date: Sun, 17 May 2020 09:32:17 +0000
Message-ID: <87979.c629769445@nixpkgs.nixlore.dev>
In-Reply-To: <87979@nixpkgs.nixlore.dev>
References: <87979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87979#issuecomment-629769445
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 Nice, I like that idea, thanks :)

Regarding the name: I think we should go with `sway-contrib` (or `sway.contrib` but that will probably cause problems with discoverability and is nested one level deeper) to make the origin as clear as possible and avoid collisions. E.g. for `swaytools` there is already a GitHub project (though it is not that popular yet and only packaged in the AUR and PyPI so far: https://github.com/tmccombs/swaytools). Current packages: https://repology.org/projects/?search=sway

If someone has a better name I'm open for suggestions :)
