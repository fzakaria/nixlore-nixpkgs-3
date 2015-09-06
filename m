From: "greedy" <greedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i18n: Add option to set console keymap from xkb
Date: Sun, 06 Sep 2015 13:49:21 +0000
Message-ID: <9675.c138086626@nixpkgs.nixlore.dev>
In-Reply-To: <9675@nixpkgs.nixlore.dev>
References: <9675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9675#issuecomment-138086626
X-GitHub-Login: greedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I originally had the xkb options inserted as interpolations as well but changed it because I was worried about what would happen if they contained shell metacharacters. I suppose any valid values wouldn't have such characters in it though. Is there an overall nix philosophy on things like this?
