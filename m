From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tig: 2.2 -> 2.2.1
Date: Mon, 10 Apr 2017 06:47:45 +0000
Message-ID: <24770.c292863638@nixpkgs.nixlore.dev>
In-Reply-To: <24770@nixpkgs.nixlore.dev>
References: <24770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24770#issuecomment-292863638
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of adding automake/autoconf and manually running ./autogen.sh, you can *probably* add ```autoreconfHook``` to ```nativeBuildInputs```. That should take care of it automatically.
