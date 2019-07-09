From: "Axel-Naumann" <Axel-Naumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Tue, 09 Jul 2019 09:54:15 +0000
Message-ID: <64319.c509576180@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-509576180
X-GitHub-Login: Axel-Naumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, now I understand. Yes that should work: we support this for building cling as part of ROOT, against already built llvm and clang. Please let me know if things don't work as expected, or better yet: let me know which changes to CMake you needed to make it work :-)
