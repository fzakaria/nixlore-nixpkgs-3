From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative containers broken since systemd-219
Date: Wed, 02 Dec 2015 18:45:00 +0000
Message-ID: <11408.c161394539@nixpkgs.nixlore.dev>
In-Reply-To: <11408@nixpkgs.nixlore.dev>
References: <11408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11408#issuecomment-161394539
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `nixos.tests.containers` passes, so that's a little strange. I hypothesize this has something to do with `autoStart = true`.
