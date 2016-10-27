From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collision between groovy LICENSE openjdk LICENSE
Date: Thu, 27 Oct 2016 21:07:52 +0000
Message-ID: <19872.c256770180@nixpkgs.nixlore.dev>
In-Reply-To: <19872@nixpkgs.nixlore.dev>
References: <19872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19872#issuecomment-256770180
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be more sensible to move it to, say, `${out}/share/<pkgname>/LICENSE` in `postInstall`?
