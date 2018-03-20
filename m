From: "zmike" <zmike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment: 0.22.1 -> 0.22.2
Date: Tue, 20 Mar 2018 13:10:24 +0000
Message-ID: <37367.c374591364@nixpkgs.nixlore.dev>
In-Reply-To: <37367@nixpkgs.nixlore.dev>
References: <37367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37367#issuecomment-374591364
X-GitHub-Login: zmike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the only file which uses alsa functions:

https://git.enlightenment.org/core/enlightenment.git/tree/src/modules/mixer/lib/backends/alsa/alsa.c?h=v0.22.2

there does not seem to be any reference to that function.

I would advise holding off on shipping 22.2, there seems to be an auth issue with the lock screen affecting some users which prevents logging back in once the screen has been locked. I expect this to be resolved within the next week.
