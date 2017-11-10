From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam can't find 32-bit libraries
Date: Fri, 10 Nov 2017 20:08:08 +0000
Message-ID: <31384.c343573278@nixpkgs.nixlore.dev>
In-Reply-To: <31384@nixpkgs.nixlore.dev>
References: <31384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31384#issuecomment-343573278
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It *should* be in http://repo.steamstatic.com/steamrt/dists/scout_beta/ but I don't see it updated. Or perhaps, the date they set at this server is just wrong...

> In general I think that maybe we can drop our own Steam Runtime for Steam -- it would help with this case but may break games and needs extensive testing. 

What is the alternative to building the runtime by ourselves?
