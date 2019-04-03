From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: split python module out
Date: Wed, 03 Apr 2019 02:31:51 +0000
Message-ID: <58859.c479305932@nixpkgs.nixlore.dev>
In-Reply-To: <58859@nixpkgs.nixlore.dev>
References: <58859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58859#issuecomment-479305932
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to get `vspipe` working if it's in the `out` output, seems to create a dependency cycle if so

Edit: Thinking about it more, it makes sense that it's in the python output (it evaluates python scripts). Might be a bit unintuitive, but still better than the previous behaviour of it not working
