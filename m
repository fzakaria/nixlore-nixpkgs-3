From: "r-raymond" <r-raymond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser does not find tor executable
Date: Tue, 14 Feb 2017 14:54:29 +0000
Message-ID: <22781.c279728794@nixpkgs.nixlore.dev>
In-Reply-To: <22781@nixpkgs.nixlore.dev>
References: <22781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22781#issuecomment-279728794
X-GitHub-Login: r-raymond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was due to a stale ~/.torbrowser4 folder in case anybody else runs into this. Removing this folder fixes the issue.
