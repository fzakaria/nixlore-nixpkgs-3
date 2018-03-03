From: "sengaya" <sengaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-lint: init at 3.4.20
Date: Sat, 03 Mar 2018 22:57:47 +0000
Message-ID: <36250.c370186668@nixpkgs.nixlore.dev>
In-Reply-To: <36250@nixpkgs.nixlore.dev>
References: <36250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36250#issuecomment-370186668
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Thanks for the feedback, much appreciated!

With fetchPypi I get an error similar to https://github.com/NixOS/nixpkgs/issues/29169
With `doCheck = false;` it works, but that's probably not the right way to "fix" it?

I probably need some help with the "make ansible a lib" topic. Should there be two packages, something like libansible and ansible? Is there a comparable package in nixpkgs where I could have a look?
