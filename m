From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: renpy and renpyMinimal don't evaluate due to sphinx and python version mismatch
Date: Sat, 26 Dec 2026 11:56:31 +0000
Message-ID: <607240.c8092355038@nixpkgs.nixlore.dev>
In-Reply-To: <607240@nixpkgs.nixlore.dev>
References: <607240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607240#issuecomment-8092355038
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226115631.i03HkubIsaaGIopR056VpLqa0l8ewvH115wzGOxikRE@z>

That could be a reasonable solution. It would be nice to include that change for all versions of Python that are currently supported / included in nixpkgs. I went back to an old project I remembered having issues using `python311` with `tqdm`, and realized it was actually the same issue with `sphinx` being unsupported (back when sphinx was still on 9.1.0).
