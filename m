From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: fix driSupport32Bit
Date: Tue, 02 Aug 2016 21:14:36 +0000
Message-ID: <17447.c237046216@nixpkgs.nixlore.dev>
In-Reply-To: <17447@nixpkgs.nixlore.dev>
References: <17447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17447#issuecomment-237046216
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... new build based on `nixos-unstable` + this PR works fine on kernel `4.6.5`, including 3D on wine32. Didn't test `4.7`, though.
