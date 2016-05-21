From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing network-manager.service systemd unit
Date: Sat, 21 May 2016 10:11:49 +0000
Message-ID: <15552.c220769876@nixpkgs.nixlore.dev>
In-Reply-To: <15552@nixpkgs.nixlore.dev>
References: <15552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15552#issuecomment-220769876
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current multiple-outputs split for NetworkManager saves 3 MiB (of 16 MiB). Because NetworkManager is currently broken, and the fact that there are several ways to fix it going forward (and I'm not sure which way is the best), I plan to revert the multiple-outputs change for NetworkManager. If someone wants those 3 MiB back, just make a (complete) patch.

CC @ttuegel, @abbradar
