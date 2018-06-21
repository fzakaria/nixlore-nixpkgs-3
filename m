From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: introduce `config.pythonPackageOverrides` for proper overrides
Date: Thu, 21 Jun 2018 08:36:17 +0000
Message-ID: <40417.c399022205@nixpkgs.nixlore.dev>
In-Reply-To: <40417@nixpkgs.nixlore.dev>
References: <40417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40417#issuecomment-399022205
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot currently get a layer of multiple overlays overriding python-packages to work. Only one layer of the python overrides is taken into account. Would this fix that?
