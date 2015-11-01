From: "blueyed" <blueyed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdb: Use mcpp as the preprocessor (fixes #9480)
Date: Sun, 01 Nov 2015 00:25:28 +0000
Message-ID: <9501.c152783051@nixpkgs.nixlore.dev>
In-Reply-To: <9501@nixpkgs.nixlore.dev>
References: <9501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9501#issuecomment-152783051
X-GitHub-Login: blueyed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that there are differences between `mcpp` and `cpp` regarding `#includes`.  See https://bugs.archlinux.org/task/46934.
