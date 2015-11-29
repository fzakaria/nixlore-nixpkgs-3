From: "x42" <x42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: it seems jack1 cannot be used
Date: Sun, 29 Nov 2015 13:19:50 +0000
Message-ID: <11079.c160416205@nixpkgs.nixlore.dev>
In-Reply-To: <11079@nixpkgs.nixlore.dev>
References: <11079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11079#issuecomment-160416205
X-GitHub-Login: x42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jack is run as user (not as root). It's a sound-server not unlike pulseaudio which is also started by the user (or the desktop session).
