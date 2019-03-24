From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No "buildTarget" for buildPhase
Date: Sun, 24 Mar 2019 06:34:31 +0000
Message-ID: <28047.c475932636@nixpkgs.nixlore.dev>
In-Reply-To: <28047@nixpkgs.nixlore.dev>
References: <28047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28047#issuecomment-475932636
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse No, this isn't fixed, but, indeed, using buildFlags should be enough:
https://github.com/NixOS/nixpkgs/blob/990eaa30d9b93e56a21d4f91e0421d4fe6eacafb/pkgs/stdenv/generic/setup.sh#L1025-L1033
https://github.com/NixOS/nixpkgs/blob/990eaa30d9b93e56a21d4f91e0421d4fe6eacafb/pkgs/stdenv/generic/setup.sh#L1064-L1073
