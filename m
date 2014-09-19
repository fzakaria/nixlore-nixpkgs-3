From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Boost Updates
Date: Fri, 19 Sep 2014 10:25:14 +0000
Message-ID: <4085.c56160731@nixpkgs.nixlore.dev>
In-Reply-To: <4085@nixpkgs.nixlore.dev>
References: <4085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4085#issuecomment-56160731
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to http://hydra.nixos.org/eval/1152095?compare=trunk#tabs-now-fail, there are a few build errors introduced by this patch. Aegisub, for instance, cannot find Boost.Chrono: http://hydra.nixos.org/build/14331673/nixlog/1/raw
