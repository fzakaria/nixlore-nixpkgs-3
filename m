From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Node.js 11 is EOL
Date: Sat, 21 Sep 2019 10:50:37 +0000
Message-ID: <69008.c533788201@nixpkgs.nixlore.dev>
In-Reply-To: <69008@nixpkgs.nixlore.dev>
References: <69008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69008#issuecomment-533788201
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's relatively new meta.knownVulnerabilities attribute, causing packages to be unusable by default but people can explicitly override. EDIT: we use this e.g. for old firefox branches like

I actually thought that this is supposed to be used for packages that have a known security issue that isn't fixed yet or can't be fixed atm.

As far as I can see it, nodejs-11_x is only used for one package (namely `sourcehut`), so I don't think that the impact by removing it isn't too hard.
