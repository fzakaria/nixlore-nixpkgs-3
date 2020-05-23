From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.31.1 -> 2.34
Date: Sat, 23 May 2020 07:59:20 +0000
Message-ID: <86954.c633003867@nixpkgs.nixlore.dev>
In-Reply-To: <86954@nixpkgs.nixlore.dev>
References: <86954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86954#issuecomment-633003867
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, we may not *have* to fix this. In principle we do not support `find_library`. Packages are required to include hardcoded paths to libraries, thereby circumventing `load_library`.
