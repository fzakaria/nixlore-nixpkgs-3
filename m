From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geckodriver update to 0.26
Date: Fri, 27 Dec 2019 12:37:38 +0000
Message-ID: <76464.c569261550@nixpkgs.nixlore.dev>
In-Reply-To: <76464@nixpkgs.nixlore.dev>
References: <76464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76464#issuecomment-569261550
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To generate a lock file:
1/ clone the source
2/ run cargo check
Even if it fails to compile, it will create a lock file.
