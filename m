From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seanime.denshi: init at 3.10.5
Date: Sun, 05 Jul 2026 13:06:58 +0000
Message-ID: <494341.c4886145820@nixpkgs.nixlore.dev>
In-Reply-To: <494341@nixpkgs.nixlore.dev>
References: <494341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494341#issuecomment-4886145820
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260705130658.sICnSq5sYPfWK3IRUcwoK-BYBbmpOMc0Ekr09YBXdyw@z>

Updated package to 3.9.0.
This update changed the electron version and added a new pre-built npm binary.
I had to add a new derivation to make it work cleanly.

The new built in libmpv player works properly, I have tested the hardware acceleration personally.
