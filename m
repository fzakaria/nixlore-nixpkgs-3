From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt: use qt5's mkDerivation
Date: Sun, 18 Aug 2019 13:59:30 +0000
Message-ID: <65482.c522324524@nixpkgs.nixlore.dev>
In-Reply-To: <65482@nixpkgs.nixlore.dev>
References: <65482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65482#issuecomment-522324524
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated this a little. It's unfortunately difficult to diagnose because applications seem to load their themes correctly, it's just the desktop that's the problem, and the desktop doesn't send logs to the system journal.
