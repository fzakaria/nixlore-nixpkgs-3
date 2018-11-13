From: "lprndn" <lprndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Image looks different in Chromium/GNOME Image Viewer and Firefox/Gimp
Date: Tue, 13 Nov 2018 14:49:58 +0000
Message-ID: <50297.c438292601@nixpkgs.nixlore.dev>
In-Reply-To: <50297@nixpkgs.nixlore.dev>
References: <50297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50297#issuecomment-438292601
X-GitHub-Login: lprndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not an expert of color management under linux but I think this is expected.
To my knowledge neither firefox, chrome nor Gnome image viewer have color management capabilities, do they? And if they have it should be configured manually anyway. Otherwise, as they use different drawing technologies, there have no reason to display anything correctly or even identically. 
I hope I'm not mistaking here.
