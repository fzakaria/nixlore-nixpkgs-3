From: "xeppaka" <xeppaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for the desktop protocol is missing in KIO after upgrading to plasma desktop 5.17.5
Date: Mon, 10 Feb 2020 19:38:47 +0000
Message-ID: <79707.c584312994@nixpkgs.nixlore.dev>
In-Reply-To: <79707@nixpkgs.nixlore.dev>
References: <79707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79707#issuecomment-584312994
X-GitHub-Login: xeppaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have the same issue. Just upgraded to 5.17.5, restarted PC and desktop shows the same error as originally reported.
![image](https://user-images.githubusercontent.com/1098039/74183493-532af500-4c45-11ea-96d3-0b59a0339457.png)

Removing cache with `rm $HOME/.cache/ksycoca5*` didn't help.
