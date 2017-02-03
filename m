From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supplicant service fails to start on resume from suspend
Date: Fri, 03 Feb 2017 11:09:49 +0000
Message-ID: <19029.c277222611@nixpkgs.nixlore.dev>
In-Reply-To: <19029@nixpkgs.nixlore.dev>
References: <19029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19029#issuecomment-277222611
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The restart after suspend doesn’t work here, even with that patch.
There are no log outputs in `journalctl`.
