From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: additional dictionaries for wps-office
Date: Mon, 06 Apr 2020 09:29:12 +0000
Message-ID: <84327.c609681612@nixpkgs.nixlore.dev>
In-Reply-To: <84327@nixpkgs.nixlore.dev>
References: <84327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84327#issuecomment-609681612
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit ugly but should work: `wps = (callPackage ...).overrideAttrs(...)`.
There may be a better solution, but I'm too hungry now to come up with one.
