From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hubstaff: init at 1.2.14
Date: Sun, 05 Nov 2017 03:05:06 +0000
Message-ID: <28873.c341945789@nixpkgs.nixlore.dev>
In-Reply-To: <28873@nixpkgs.nixlore.dev>
References: <28873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28873#issuecomment-341945789
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej, absolutely! I’m terribly sorry. I was sure `libexec` was not in `config.environment.pathsToLink`, and that this was it’s whole purpose (not to be linked). Fixed.
