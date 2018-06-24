From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl.bin depends on perl because of c_rehash
Date: Sun, 24 Jun 2018 15:13:19 +0000
Message-ID: <19965.c399763891@nixpkgs.nixlore.dev>
In-Reply-To: <19965@nixpkgs.nixlore.dev>
References: <19965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19965#issuecomment-399763891
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, “wrong”..  the fact remains that openssl itself is < 4MB and the perl dependency increases the closure size by almost 50MB for something i haven’t even ever heard anyone mention anywhere ever so.. i guess “meh”
