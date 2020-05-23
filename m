From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: 1.0.0-errata1 -> 2.0.0
Date: Sat, 23 May 2020 22:43:29 +0000
Message-ID: <88439.c633149886@nixpkgs.nixlore.dev>
In-Reply-To: <88439@nixpkgs.nixlore.dev>
References: <88439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88439#issuecomment-633149886
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aomedia patch submission seems too convoluted. Feel free to submit it as if you wrote it yourself. The only thing I would change is set `exec_prefix` to `${prefix}` (literally, as it was before my patch) in case prefix and exec_prefix are the same, so that other distributions will see the usual `exec_prefix=${prefix}` in their .pc.
