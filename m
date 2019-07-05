From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brave Browser and Pulse Audio : No Sound
Date: Fri, 05 Jul 2019 08:31:31 +0000
Message-ID: <63966.c508678647@nixpkgs.nixlore.dev>
In-Reply-To: <63966@nixpkgs.nixlore.dev>
References: <63966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63966#issuecomment-508678647
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not surprising, our copy of Brave is using `alsaLib` instead of `libpulseaudio`.
Chromium is built with PA, so presumably Brave supports it also.
