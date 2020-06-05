From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Fri, 05 Jun 2020 18:26:38 +0000
Message-ID: <87258.c639689289@nixpkgs.nixlore.dev>
In-Reply-To: <87258@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#issuecomment-639689289
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This works fine for me, @breakds .
> From my point of with this LGTM.

Okay I figured out what went wrong. I did not use the nodejs 12 version. It worked after I explicitly specify that. Thank you!
