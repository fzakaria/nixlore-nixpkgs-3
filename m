From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix .desktop file name
Date: Mon, 13 Nov 2017 10:32:37 +0000
Message-ID: <23518.c343877926@nixpkgs.nixlore.dev>
In-Reply-To: <23518@nixpkgs.nixlore.dev>
References: <23518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23518#issuecomment-343877926
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 I would be glad to get more insights from your side. I am not too familiar with KDE, but there should be an actual file describing the content of the launcher. Could you dig into the issue and find why it looks for /run/current-system/sw/share/applications/chromium.desktop ? Could you in particular look into `~/.config/mimeapps.list` ?
