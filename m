From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pdfmod module
Date: Tue, 18 Dec 2018 15:19:44 +0000
Message-ID: <52484.c448256249@nixpkgs.nixlore.dev>
In-Reply-To: <52484@nixpkgs.nixlore.dev>
References: <52484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52484#issuecomment-448256249
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a responsibility of your desktop environment to enable GConf database, if you want to support legacy programs. Adding a module for each legacy program is too clutter-some, I would suggest introducing `programs.legacy.gconf.enable` instead.

Bumping the mono version is fine with me, though the requirement is weird – pdfmod is dead package after all.
