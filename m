From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: buildFHSUserEnv doesn't work inside sandbox
Date: Wed, 01 Nov 2017 20:34:18 +0000
Message-ID: <31104.c341233753@nixpkgs.nixlore.dev>
In-Reply-To: <31104@nixpkgs.nixlore.dev>
References: <31104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31104#issuecomment-341233753
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably makes sense to mount /run and /sys only if available.

Yes, +1 for working buildFHSUserEnv in sandboxed build.
