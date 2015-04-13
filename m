From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildEnv: Check the content of colliding paths.
Date: Mon, 13 Apr 2015 11:56:12 +0000
Message-ID: <5096.c92325695@nixpkgs.nixlore.dev>
In-Reply-To: <5096@nixpkgs.nixlore.dev>
References: <5096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5096#issuecomment-92325695
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ghcWithPackages` does not use `ignoreCollisions = true`. Even if it would, I am not aware of any case where identical files would collide.
