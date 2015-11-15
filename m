From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Found workaround] Steam broken with radeon foss drivers on unstable (16.03pre71289.7ae05ed)
Date: Sun, 15 Nov 2015 16:57:53 +0000
Message-ID: <10950.c156829069@nixpkgs.nixlore.dev>
In-Reply-To: <10950@nixpkgs.nixlore.dev>
References: <10950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-156829069
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the resulting chrootenv looks veery old, I think it was like that somewhere in the spring and definitely before 15.09. Try this branch: https://github.com/abbradar/nixpkgs/tree/steam-stdlibc . It's on top of latest `unstable` channel.
