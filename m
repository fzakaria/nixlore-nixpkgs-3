From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hmatrix: broken libgfortran linkage
Date: Tue, 09 Jan 2018 16:42:23 +0000
Message-ID: <30867.c356341148@nixpkgs.nixlore.dev>
In-Reply-To: <30867@nixpkgs.nixlore.dev>
References: <30867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30867#issuecomment-356341148
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will work if you add `gfortran.cc.lib` to your `packages`.
