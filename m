From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add jenkins continuous integration server and user.
Date: Thu, 27 Feb 2014 11:10:51 +0000
Message-ID: <1831.c36231660@nixpkgs.nixlore.dev>
In-Reply-To: <1831@nixpkgs.nixlore.dev>
References: <1831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1831#issuecomment-36231660
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! I'd probably rather see everything defined in one module as `services.jenkins.user`, `services.jenkins.master` and `services.jenkins.slave`, but it's not that important.
