From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.28.2 -> 1.0.1
Date: Thu, 29 Sep 2016 02:29:45 +0000
Message-ID: <19064.c250354966@nixpkgs.nixlore.dev>
In-Reply-To: <19064@nixpkgs.nixlore.dev>
References: <19064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19064#issuecomment-250354966
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I'm curious about:

We use `"${bash}/bin/bash"` in some places, and `stdenv.shell` in others. I wonder if we can just use `stdenv.shell` in all cases...
