From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bspwm: 0.9 -> 0.9.1 (16.03 channel)
Date: Sat, 07 May 2016 07:59:34 +0000
Message-ID: <15145.c217616868@nixpkgs.nixlore.dev>
In-Reply-To: <15145@nixpkgs.nixlore.dev>
References: <15145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15145#issuecomment-217616868
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryneeverett Thanks. I was having this issue but i really just had to remove the socket (laptop battery died and the socket didn't get cleaned up).

Any reason to not backport https://github.com/baskerville/bspwm/commit/645ad38885bb19a33daa7bd2ec69adc1e51963d4 to 0.9.0 via patch?
