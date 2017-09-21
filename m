From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttwatch: init at 2017-04-20
Date: Thu, 21 Sep 2017 15:55:49 +0000
Message-ID: <29643.c331200926@nixpkgs.nixlore.dev>
In-Reply-To: <29643@nixpkgs.nixlore.dev>
References: <29643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29643#issuecomment-331200926
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$out/bin/ttbin2mysports` is missing the executable bit. The shebang should then get also be automatically fixed by our fixup phase.
