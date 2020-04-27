From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] p4v: 2017.3.1601999 -> 2020.1.1946989
Date: Mon, 27 Apr 2020 07:40:58 +0000
Message-ID: <86078.c619794539@nixpkgs.nixlore.dev>
In-Reply-To: <86078@nixpkgs.nixlore.dev>
References: <86078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86078#issuecomment-619794539
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl thanks, but I'm not sure how I could compile or use a different stdenv in the derivation. Also, to me it looks like the problem is not in the stdenv, but in the Qt libraries, since it works when I use the pre-built libraries shipped by upstream (which does not include `libstdc++.so.6`).

Maybe the Qt libraries have to be compiled with different flags or version information? Do you have an idea how to do this?
