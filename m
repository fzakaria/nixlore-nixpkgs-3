From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clonehero: init at 0.23.2.2
Date: Wed, 28 Aug 2019 20:23:13 +0000
Message-ID: <67643.c525907449@nixpkgs.nixlore.dev>
In-Reply-To: <67643@nixpkgs.nixlore.dev>
References: <67643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67643#issuecomment-525907449
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 It looks like you launched the game before without the ``libXrandr`` runtime dependency and it's disabled native resolution detection. I had the hardest time trying to figure out how to get the game running because of this:

![Screenshot from 2019-08-28 18:07:23](https://user-images.githubusercontent.com/382041/63895978-bfc77580-c9be-11e9-89ca-48fb7fc676a5.png)

Try updating `/home/andy/.config/unity3d/srylain Inc_/Clone Hero/prefs` so that `Screenmanager Resolution Use Native` is ``1`` instead of ``0``.
