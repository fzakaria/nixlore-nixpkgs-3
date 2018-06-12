From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: 60.0.3112.90 -> 61.0.3163.79 [security]
Date: Tue, 12 Jun 2018 22:10:06 +0000
Message-ID: <29335.c396750813@nixpkgs.nixlore.dev>
In-Reply-To: <29335@nixpkgs.nixlore.dev>
References: <29335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29335#issuecomment-396750813
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. That must have been the time, the flag was defaulted to `false`. I deleted those lines, because the `.so` files had vanished from the build and made the `cp` fail. In hindsight, it would have made more sense to insert a conditional instead, or even look for the flag ...

Thanks for digging this one out. I hope your build succeeds!
