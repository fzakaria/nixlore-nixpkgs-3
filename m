From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duplicity-0.8.10 fails its test suite
Date: Sun, 15 Mar 2020 09:06:45 +0000
Message-ID: <82618.c599184856@nixpkgs.nixlore.dev>
In-Reply-To: <82618@nixpkgs.nixlore.dev>
References: <82618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82618#issuecomment-599184856
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting 5a0bbfa7f27e554866f4a248d0ab2d6c3de9e78d solves this issue. There is also duplicity 0.8.1 which includes a workaround for par2cmdline 0.8.1 according to the changelog. cc @jtojnar
