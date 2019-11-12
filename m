From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emojis too big in gnome-terminal
Date: Tue, 12 Nov 2019 19:34:32 +0000
Message-ID: <73303.c553078622@nixpkgs.nixlore.dev>
In-Reply-To: <73303@nixpkgs.nixlore.dev>
References: <73303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73303#issuecomment-553078622
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've actually dropped `fonts.fontconfig.ultimate.enable = true;` on master because it's seriously outdated. Can you try disabling it? When we added a default emoji font to NixOS we had to switch to using default fontconfig configuration.
