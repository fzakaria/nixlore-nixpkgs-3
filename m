From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3 build is broken
Date: Sat, 23 May 2015 20:59:36 +0000
Message-ID: <7957.c104944210@nixpkgs.nixlore.dev>
In-Reply-To: <7957@nixpkgs.nixlore.dev>
References: <7957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7957#issuecomment-104944210
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, even if the git command is removed, there are some perl errors later on. It's probably beyond me to fix at this point. Also, from looking at hydra, it seems that the build started failing some time after the last changes to the i3 package - so maybe some perl infrastructure changes or similar are at fault?
