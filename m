From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed: very ancient version of nwjs
Date: Mon, 19 Mar 2018 13:11:26 +0000
Message-ID: <37361.c374206169@nixpkgs.nixlore.dev>
In-Reply-To: <37361@nixpkgs.nixlore.dev>
References: <37361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37361#issuecomment-374206169
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Profpatsch!

Thanks a lot for working on this. It's been a while ago since I worked on this part of `nixpkgs`, but I slightly remember that I had to deal with several outdated versions when dealing with `zed`.
I'll definitely have a look into this in the next days, hopefully there's a patch by some contributors (or it's easy to file one to fix this).

However the project isn't too active, so at least when we suffer from more further breaks or security issues because of severely outdated dependencies, we shouldn't hesitate to mark this package as broken or even drop it entirely (unless there are folks heavily relying on this).
