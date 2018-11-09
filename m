From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zotero can't open pdf/open links
Date: Fri, 09 Nov 2018 17:07:35 +0000
Message-ID: <48814.c437426686@nixpkgs.nixlore.dev>
In-Reply-To: <48814@nixpkgs.nixlore.dev>
References: <48814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48814#issuecomment-437426686
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

whats the problem with the sync? A missing library as well or is there a reported upstream bug? I guess for now it's the best solution IMHO to override `targetPkgs` of the FHS expression until somebody (maybe me in the next weeks, hopefully) actually implements a source build for this package.

Regarding nextcloud: we can talk in the IRC if you're experiencing issues, I may help (running nextcloud for ~2 months successfully on one of my NixOS servers :))
