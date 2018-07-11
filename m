From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: free up floating point textures (patents expired), 8.1.2 -> 8.1.4
Date: Wed, 11 Jul 2018 19:24:48 +0000
Message-ID: <43378.c404282802@nixpkgs.nixlore.dev>
In-Reply-To: <43378@nixpkgs.nixlore.dev>
References: <43378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43378#issuecomment-404282802
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4. `mesa-noglu-18.1.3` also seems building on `meson` `ninja` fine.

I just inserted them (`meson` `ninja` and asked `bison` `flex`), and not removed `autoreconfHook` or anything.

`mesa-noglu-18.1.3` builds successfully and fails on post-build tasks. I did not understood cause of error at current point in time.

I would post error log in below messages.
