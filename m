From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy built against buggy OpenBLAS in 18.09 - should we follow numpy builds?
Date: Thu, 15 Nov 2018 18:07:55 +0000
Message-ID: <50407.c439136238@nixpkgs.nixlore.dev>
In-Reply-To: <50407@nixpkgs.nixlore.dev>
References: <50407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50407#issuecomment-439136238
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is indeed threading-related. I don't see errors if I tell OpenBLAS to use only one thread (`OMP_NUM_THREADS=1`).
