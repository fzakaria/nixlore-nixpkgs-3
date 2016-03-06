From: "mkovaxx" <mkovaxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.av: init at 0.2.4
Date: Sun, 06 Mar 2016 18:04:02 +0000
Message-ID: <13706.c192949650@nixpkgs.nixlore.dev>
In-Reply-To: <13706@nixpkgs.nixlore.dev>
References: <13706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13706#issuecomment-192949650
X-GitHub-Login: mkovaxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean built, then ran the tests. The only failures were due to missing test assets, so I temporarily turned off the tests in the Nix package, and filed https://github.com/mikeboers/PyAV/issues/152.
