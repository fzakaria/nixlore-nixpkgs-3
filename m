From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 19.09 + lightdm + home-manager cannot log in
Date: Tue, 21 Apr 2020 21:15:30 +0000
Message-ID: <70142.c617418125@nixpkgs.nixlore.dev>
In-Reply-To: <70142@nixpkgs.nixlore.dev>
References: <70142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70142#issuecomment-617418125
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ralith The solution is to enable some sort of desktop manager, xterm. It was in the release notes when this was relevant. The bug is more of a home-manager issue, so it lives there https://github.com/rycee/home-manager/issues/1116. The docs could be updated there to enable xterm, or it could provide a nixos module with an empty one.
