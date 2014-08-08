From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New OpenSSL vulnerabilities
Date: Fri, 08 Aug 2014 07:54:43 +0000
Message-ID: <3485.c51573257@nixpkgs.nixlore.dev>
In-Reply-To: <3485@nixpkgs.nixlore.dev>
References: <3485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3485#issuecomment-51573257
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update is available in `staging` and `release-14.04`. I suggest we let Hydra re-build `staging`, then we check how the build status compares to `master`, and if everythink looks good, then we merge `staging` with a day or two.
