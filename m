From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: enable texture floats
Date: Sat, 25 Aug 2018 20:17:53 +0000
Message-ID: <45631.c415993984@nixpkgs.nixlore.dev>
In-Reply-To: <45631@nixpkgs.nixlore.dev>
References: <45631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45631#issuecomment-415993984
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa indeed compiles texture floats by default now: [here's the commit](https://cgit.freedesktop.org/mesa/mesa/commit/configure.ac?id=66673bef941af344314fe9c91cad8cd330b245eb).  But this commit is only in the master branch, and not in the 18.1.* releases.
