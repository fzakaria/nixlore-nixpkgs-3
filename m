From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage: files modified time are lost
Date: Wed, 26 Aug 2020 19:50:26 +0000
Message-ID: <54955.c681088811@nixpkgs.nixlore.dev>
In-Reply-To: <54955@nixpkgs.nixlore.dev>
References: <54955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54955#issuecomment-681088811
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could allow passing a different value for mtime.
That doesn't make the build impure, but does allow the caller to specify a better time.

Would that be the same mtime for **every** files?
