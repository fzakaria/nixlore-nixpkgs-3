From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exhibitor: init at 3.4.9
Date: Thu, 20 Jul 2017 09:36:47 +0000
Message-ID: <27508.c316651520@nixpkgs.nixlore.dev>
In-Reply-To: <27508@nixpkgs.nixlore.dev>
References: <27508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27508#issuecomment-316651520
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree a behavior like `buildRustPackage` would be ideal. But this require some tooling we currently don't have in place at the moment, right? That's why I came up with the idea of not storing `project-info.json` in nixpkgs instead as temporal solution. If somebody updates the package it is probably not required to store that file in the same place as the old one. Hence we would not rely on a single person to maintain this package.
