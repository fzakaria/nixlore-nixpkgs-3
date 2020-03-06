From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] signal-desktop: 1.31.0 -> 1.32.0 (backport)
Date: Fri, 06 Mar 2020 20:31:41 +0000
Message-ID: <81818.c595953181@nixpkgs.nixlore.dev>
In-Reply-To: <81818@nixpkgs.nixlore.dev>
References: <81818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81818#issuecomment-595953181
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.signal-desktop` also OOM'ed locally or timed out (something else is probably broken), but running Signal-Desktop in a test VM seemed fine.
