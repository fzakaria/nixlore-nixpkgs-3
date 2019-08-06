From: "HugoReeves" <HugoReeves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: v1.8.5 -> v1.8.6; support wayland
Date: Tue, 06 Aug 2019 21:13:33 +0000
Message-ID: <65284.c518846372@nixpkgs.nixlore.dev>
In-Reply-To: <65284@nixpkgs.nixlore.dev>
References: <65284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65284#issuecomment-518846372
X-GitHub-Login: HugoReeves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has broken installs on Darwin (at least for me) due to inclusion of wl-clipboard which does not build on Darwin. I'm working on a PR to fix the issue.
