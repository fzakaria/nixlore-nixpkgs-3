From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add openjdk8
Date: Mon, 19 Jan 2015 18:40:25 +0000
Message-ID: <5833.c70540577@nixpkgs.nixlore.dev>
In-Reply-To: <5833@nixpkgs.nixlore.dev>
References: <5833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5833#issuecomment-70540577
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I fail at creating a bootstrap package that contains native2ascii (which seems to be necessary with jdk8). Pinging @shlevy and @edolstra as they seem to be maintaining jdk7. I can't even reproduce the build of the old bootstrapjdk using openjdk7 as an input to make-bootstrap.nix.
