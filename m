From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackaudio: 1.9.10 -> 1.9.11-RC1
Date: Fri, 16 Jun 2017 16:41:01 +0000
Message-ID: <26626.c309074932@nixpkgs.nixlore.dev>
In-Reply-To: <26626@nixpkgs.nixlore.dev>
References: <26626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26626#issuecomment-309074932
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We discussed this on IRC. There hasn't been a jack2 release in 3 years, and this version is considered stable except that they need to fix Windows and OsX builds before cutting a final release: http://jack-audio.10948.n7.nabble.com/Jack-Devel-JACK2-1-9-11-RC1-is-now-tagged-td19490.html

If that doesn't happen, and this version is adopted by mainstream audio distros i.e. it becomes a de-facto release, then I'd be happy to include it in nixpkgs, but personally, I would like to wait a bit for things to settle down.
