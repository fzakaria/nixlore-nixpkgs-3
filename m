From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nikola: init at 7.8.4
Date: Wed, 17 May 2017 10:48:34 +0000
Message-ID: <25849.c302054605@nixpkgs.nixlore.dev>
In-Reply-To: <25849@nixpkgs.nixlore.dev>
References: <25849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25849#issuecomment-302054605
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'll make that fix (application -> module) today perhaps. Anyway, I couldn't get it working with Python 2 because Nix contains only Python 3 supported version of doit, which is a dependency of Nikola. Python 2 support would require older doit 0.29.0 (which on the other hand doesn't support Python 3.3). Is there any sensible way to support Python 2 then?
