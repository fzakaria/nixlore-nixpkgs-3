From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't enable copy-com service
Date: Tue, 13 Oct 2015 18:31:41 +0000
Message-ID: <10379.c147805252@nixpkgs.nixlore.dev>
In-Reply-To: <10379@nixpkgs.nixlore.dev>
References: <10379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10379#issuecomment-147805252
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, that journal output wasn't as helpful as I'd hoped. `CopyConsole` works fine here too, and at the moment I don't have a NixOS system around to play with.

Random idea: maybe CopyConsole tries to perform DNS lookups before the network is fully configured, fails, and doesn't try again. What does restarting the service (once you have a verified working network connection) produce?
