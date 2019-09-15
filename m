From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Icons doens't showed in Eolie
Date: Sun, 15 Sep 2019 20:08:03 +0000
Message-ID: <68851.c531595233@nixpkgs.nixlore.dev>
In-Reply-To: <68851@nixpkgs.nixlore.dev>
References: <68851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68851#issuecomment-531595233
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It works if i start it from KDE menu (or Krunner) tada
> But if i run it with Konsole, it still does not have icons confused

I believe there's something wrong with the child environment konsole produces
* #67691

> Another bug (i don't know if i should open another issue), the parameters are lost at each new session confused

Is that an issue in Eolie? If so, it's kinda out of date. Perhaps we should update it.
