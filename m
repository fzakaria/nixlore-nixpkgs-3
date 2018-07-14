From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hmatrix: broken libgfortran linkage
Date: Sat, 14 Jul 2018 09:25:25 +0000
Message-ID: <30867.c405011169@nixpkgs.nixlore.dev>
In-Reply-To: <30867@nixpkgs.nixlore.dev>
References: <30867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30867#issuecomment-405011169
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this problem as well.  I was able to fix it by using the suggestion by @Fuuzetsu.  I am using a relatively recent version of nixpkgs `unstable`.
