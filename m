From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell dictionary
Date: Fri, 16 Jun 2017 11:50:22 +0000
Message-ID: <1000.c309006259@nixpkgs.nixlore.dev>
In-Reply-To: <1000@nixpkgs.nixlore.dev>
References: <1000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1000#issuecomment-309006259
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I am correct this is supposed to be solved with #24425 and can therefore be closed.

I've just opened https://github.com/NixOS/nixpkgs/pull/26622 where composition is used instead of going through the profiles to find the dictionaries.
