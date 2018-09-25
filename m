From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Tue, 25 Sep 2018 17:06:40 +0000
Message-ID: <45950.c424424573@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-424424573
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is releasing 3.30.1 today. In particular `libsoup` is at 2.64.1, in the news file they do note that meson isn't «official» yet so it might be good to switch back to the supported build system in the meantime as we're seeing some failures due to libsoup (eg. with `hardinfo`). Though I haven't tested if it fixes the issue yet.
