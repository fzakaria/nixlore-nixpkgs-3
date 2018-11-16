From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy built against buggy OpenBLAS in 18.09 - should we follow numpy builds?
Date: Fri, 16 Nov 2018 10:26:15 +0000
Message-ID: <50407.c439350112@nixpkgs.nixlore.dev>
In-Reply-To: <50407@nixpkgs.nixlore.dev>
References: <50407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50407#issuecomment-439350112
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading through the openblas issue, the threading bug should finally be properly fixed in 0.3.4, which might be released this weekend: https://github.com/xianyi/OpenBLAS/pull/1865#issuecomment-437961004  I think we should then use 0.3.4 for both 18.09 and master.
