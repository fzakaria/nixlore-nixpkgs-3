From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc.x86_64-darwin broken on master
Date: Sat, 21 Apr 2018 09:00:32 +0000
Message-ID: <39177.c383279425@nixpkgs.nixlore.dev>
In-Reply-To: <39177@nixpkgs.nixlore.dev>
References: <39177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39177#issuecomment-383279425
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks a bit racy too me. @LnL7 does macOS refuses to re-bind tcp sockets within a certain timeout?
