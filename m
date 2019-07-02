From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 71: imagemagick-6.9.9-34: 4 advisories
Date: Tue, 02 Jul 2019 20:52:31 +0000
Message-ID: <64178.c507840164@nixpkgs.nixlore.dev>
In-Reply-To: <64178@nixpkgs.nixlore.dev>
References: <64178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64178#issuecomment-507840164
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @the-kenny 

Do you think we could reasonably drop imagemagick 6 and switch to 7 as the default? Otherwise it looks like we'll be stuck trying to backport patches forever, as upstream looks like it's no longer even providing with downloading links for the v6.
