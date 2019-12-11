From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Wed, 11 Dec 2019 10:52:21 +0000
Message-ID: <75247.c564487000@nixpkgs.nixlore.dev>
In-Reply-To: <75247@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#issuecomment-564487000
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @primeos, thank you for your extensive review ! I've re-read what you said on #67704 and with the information you given I've changed the way I implemented it :

 - We now have a wrapper separated from sway itself.
 - I've moved the wrapper from the `sway` module (`programs.sway`) to the wrapper itself.
    - It is enabled by default, and it has a toggle named `withBaseWrapper`.
 - I've added a toggle named  `withGAppsWrapper`, disabled by default.

I did not understood what you meant with the `swaybg` part on your last review. Could you please clarify this point ? :)
