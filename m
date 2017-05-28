From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dkimproxy: init at 1.4.1
Date: Sun, 28 May 2017 17:44:22 +0000
Message-ID: <26147.c304529257@nixpkgs.nixlore.dev>
In-Reply-To: <26147@nixpkgs.nixlore.dev>
References: <26147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26147#issuecomment-304529257
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so it looks like I failed my test process and the issue is not the switch between `mkDerivation` and `buildPerlPackage` but rather an environment issue (running with `env -i` makes the failure appear).

I don't really know how I got to this, but will try pushing a corrected version as soon as possible.
