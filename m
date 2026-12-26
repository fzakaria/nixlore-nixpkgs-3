From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amule and clementine: Missing program icons
Date: Sat, 26 Dec 2026 21:17:56 +0000
Message-ID: <434169.c8103495694@nixpkgs.nixlore.dev>
In-Reply-To: <434169@nixpkgs.nixlore.dev>
References: <434169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434169#issuecomment-8103495694
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for amule, the app has a wmclass of `org.amule.aMule.gui` but the desktop item sets `StartupWMClass=org.amule.aMule` (missing the suffix) I am a little unsure of the packaging for it so I'm not comfortable fixing it myself. 

i'm not seeing this issue for clementine, at least on gnome
