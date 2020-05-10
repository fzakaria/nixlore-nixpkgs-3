From: "SlothOfAnarchy" <SlothOfAnarchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/znapzend: Use generic mbuffer path
Date: Sun, 10 May 2020 21:17:42 +0000
Message-ID: <87280.c626391109@nixpkgs.nixlore.dev>
In-Reply-To: <87280@nixpkgs.nixlore.dev>
References: <87280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87280#issuecomment-626391109
X-GitHub-Login: SlothOfAnarchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used to work for my systems until I upgraded only one of them to 20.03, that's how I found this bug.

> What I'm suggesting now though is to see if just using `mbuffer` will work, hopefully znapzend will look up the binary in `PATH` then, which would be system-agnostic

Good suggestion, I replaced the path with just `mbuffer`, this also works on my systems.
