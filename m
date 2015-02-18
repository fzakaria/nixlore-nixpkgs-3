From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated fcgiwrap's systemd unit to match upstream version.
Date: Wed, 18 Feb 2015 23:54:51 +0000
Message-ID: <6440.c74974747@nixpkgs.nixlore.dev>
In-Reply-To: <6440@nixpkgs.nixlore.dev>
References: <6440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6440#issuecomment-74974747
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway I wonder why you got that "Failed to bind: Address already in use" anyway, was that using a unix socket? Perhaps the different fcgiwrap processes tried to bind to the same unix socket?
