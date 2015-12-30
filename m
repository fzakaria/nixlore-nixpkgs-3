From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cool-retro-term fails to run
Date: Wed, 30 Dec 2015 16:50:20 +0000
Message-ID: <12027.c168032727@nixpkgs.nixlore.dev>
In-Reply-To: <12027@nixpkgs.nixlore.dev>
References: <12027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12027#issuecomment-168032727
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we just tell `makeQtWrapper` that there's some QML stuff elsewhere? It's probably not the cleanest solution, but it would allow the package to work.
