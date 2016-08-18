From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add versatile "emacsWrapper"
Date: Thu, 18 Aug 2016 13:16:44 +0000
Message-ID: <17806.c240719484@nixpkgs.nixlore.dev>
In-Reply-To: <17806@nixpkgs.nixlore.dev>
References: <17806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17806#issuecomment-240719484
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not even sure that my Emacs configuration is correct (at least, it is different from the recommended setup).

Your configuration should be equivalent to the recommendation, i.e. overriding `emacsPackagesNg` and overriding `emacs` should commute.
