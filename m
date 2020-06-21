From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maestral: 0.6.4 -> 1.1.0
Date: Sun, 21 Jun 2020 16:59:34 +0000
Message-ID: <88698.c647154220@nixpkgs.nixlore.dev>
In-Reply-To: <88698@nixpkgs.nixlore.dev>
References: <88698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88698#issuecomment-647154220
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There has been a bulk update of Python packages. I've removed my dropbox update because it's already been updated on master, but I've had to add a new commit for the updated Pyro package, which fails some networking tests that have been added between 5.7 and 5.10.
