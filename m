From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Archive fetched by fetchFromGitHub is unpacked regardless of hash check
Date: Thu, 20 Jun 2019 13:15:00 +0000
Message-ID: <63564.c504021208@nixpkgs.nixlore.dev>
In-Reply-To: <63564@nixpkgs.nixlore.dev>
References: <63564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63564#issuecomment-504021208
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I think we could also use `fetchurl` because GitHub can produce other types of tarballs as well. Unfortunately, such a change would invalidate all existing hashes.
