From: "bradediger" <bradediger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: 1.0.25.127 -> 1.0.26.125
Date: Mon, 28 Mar 2016 16:22:20 +0000
Message-ID: <14273.c202470107@nixpkgs.nixlore.dev>
In-Reply-To: <14273@nixpkgs.nixlore.dev>
References: <14273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14273#issuecomment-202470107
X-GitHub-Login: bradediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheenobu Yeah, the `unfree` license inhibits binary distribution in channels. If it were redistributable, the `unfreeRedistributable` license allows binary builds, but I haven't reviewed the license to see whether that is possible (I assume not).
