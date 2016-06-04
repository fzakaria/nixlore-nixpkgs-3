From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail [Error: the sandbox is not setuid root]
Date: Sat, 04 Jun 2016 12:55:36 +0000
Message-ID: <15970.c223754216@nixpkgs.nixlore.dev>
In-Reply-To: <15970@nixpkgs.nixlore.dev>
References: <15970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15970#issuecomment-223754216
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me, that trace suggests that the upstream profile for chromium fails to mesh with NixOS somehow, I don't know off hand what it could be exactly. Two things: 1) you could try bumping firejail (0.9.38 is old) and see if that helps; and/or 2) write your own profiles. Perhaps something like `programs.firejail` for better NixOS integration out of the box is warranted.
