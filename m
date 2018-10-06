From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opera crashes when saving an image
Date: Sat, 06 Oct 2018 12:22:45 +0000
Message-ID: <47968.c427569568@nixpkgs.nixlore.dev>
In-Reply-To: <47968@nixpkgs.nixlore.dev>
References: <47968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47968#issuecomment-427569568
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it only crash on that specific image or other images as well?
Does it crash when you try to save a web page?
Do you see any errors when you run Opera from terminal?
What desktop environment do you use? GTK’s file chooser might need some schemas installed (e.g. by adding `wrapGAppsHook` dependency).
