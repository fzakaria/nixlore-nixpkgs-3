From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mytetra: init at 1.42.2
Date: Fri, 17 Mar 2017 22:44:52 +0000
Message-ID: <23922.c287489458@nixpkgs.nixlore.dev>
In-Reply-To: <23922@nixpkgs.nixlore.dev>
References: <23922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23922#issuecomment-287489458
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But tray icon is not visible - again svg is used for that, if I swap it with other format like png - then tray icon becomes visible

What tray are you using? It might not support SVG icons. In any case, it doesn't sound like a problem on the Qt side, if the rest of the SVG icons render correctly.
