From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Found workaround] Steam broken with radeon foss drivers on unstable (16.03pre71289.7ae05ed)
Date: Sun, 14 Aug 2016 12:32:11 +0000
Message-ID: <10950.c239671257@nixpkgs.nixlore.dev>
In-Reply-To: <10950@nixpkgs.nixlore.dev>
References: <10950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-239671257
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after messing with steam for a few hours, i managed to get it to run with https://gist.github.com/cleverca22/2fcaa5852bf13d80aa7b6bb3b285be9f

this proves that its not the opengl drivers lacking a feature like i first suspected, and it now feels like steam.sh is breaking the opengl drivers, i've begun editing mesa to make it more debugable
