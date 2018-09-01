From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-3: Make `configureFlags` a list
Date: Sat, 01 Sep 2018 08:53:27 +0000
Message-ID: <45888.c417844044@nixpkgs.nixlore.dev>
In-Reply-To: <45888@nixpkgs.nixlore.dev>
References: <45888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45888#issuecomment-417844044
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt 3.3 is from February 2004. I think it's time we drop it from our repository. I see 2 applications using it, `lprof`, which should be able to use a newer version, and an old version of `taskjuggler`.
