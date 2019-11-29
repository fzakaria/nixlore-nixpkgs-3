From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser on ubuntu core dump
Date: Fri, 29 Nov 2019 00:48:01 +0000
Message-ID: <66755.c559626152@nixpkgs.nixlore.dev>
In-Reply-To: <66755@nixpkgs.nixlore.dev>
References: <66755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66755#issuecomment-559626152
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it's an issue with openGL in nixpkgs...
Do you have simular errors when running other programs that create openGL contexts?
Maybe try running glxinfo/glxgears from nixpkgs and the other package manager.
