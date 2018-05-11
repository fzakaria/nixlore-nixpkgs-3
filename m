From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to define the broadcast address for statically configured interfaces
Date: Fri, 11 May 2018 20:59:22 +0000
Message-ID: <34026.c388484097@nixpkgs.nixlore.dev>
In-Reply-To: <34026@nixpkgs.nixlore.dev>
References: <34026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34026#issuecomment-388484097
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a problem for `bird`, which complains that there is no broadcast address on statically defined interfaces (which, for a system running `bird`, is almost certainly going to be the case for most, if not all, interfaces).
