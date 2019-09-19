From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.elpy: drop package
Date: Thu, 19 Sep 2019 22:29:20 +0000
Message-ID: <68217.c533332551@nixpkgs.nixlore.dev>
In-Reply-To: <68217@nixpkgs.nixlore.dev>
References: <68217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68217#issuecomment-533332551
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the pypi package now is essentially a no-op stub so that it didn't "break" other package installations. See the attached discussion. jorgenschaefer/elpy#1583
