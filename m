From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc7 cannot be (cross-)built
Date: Wed, 27 May 2020 02:49:58 +0000
Message-ID: <88554.c634395484@nixpkgs.nixlore.dev>
In-Reply-To: <88554@nixpkgs.nixlore.dev>
References: <88554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88554#issuecomment-634395484
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that's the problem, then for cross we can build `gccX` with `gccXStdenv`.
