From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atom and atom-beta: undefined symbol udata_setCommonData_59
Date: Thu, 14 Feb 2019 23:37:36 +0000
Message-ID: <55789.c463846910@nixpkgs.nixlore.dev>
In-Reply-To: <55789@nixpkgs.nixlore.dev>
References: <55789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55789#issuecomment-463846910
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that you're using the atom from `unstable` on `18.09`?
I think that's partially the problem.

I believe that this issue was a problem in an older version of electron and has now been fixed.
