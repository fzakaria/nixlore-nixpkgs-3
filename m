From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 20190129-beta -> 2020.03
Date: Mon, 20 Jul 2020 11:41:03 +0000
Message-ID: <83302.c660976243@nixpkgs.nixlore.dev>
In-Reply-To: <83302@nixpkgs.nixlore.dev>
References: <83302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83302#issuecomment-660976243
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2020.07 has been released since, which includes the upstream fix mentioned above.

I tried adapting this PR to 2020.07, https://github.com/raboof/nixpkgs/commit/9295927117fe56b151615d1af22b23e52ec6b5d8 - which can now be a bit simpler, but unfortunately `libmeshlab-common.so` is not correctly linked. I guess this needs a `patchelf` invocation somewhere, but I'm not sure where exactly.
