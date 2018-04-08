From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Sun, 08 Apr 2018 21:38:30 +0000
Message-ID: <37857.c379584758@nixpkgs.nixlore.dev>
In-Reply-To: <37857@nixpkgs.nixlore.dev>
References: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857#issuecomment-379584758
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bkchr  This is strange. `hp-setup` worked for printer installation. I removed the printer from CUPS, then ran hp-setup and it added printer and fax.  
Flushed iptables - but no success with scanner. `hp-toolbox` still complains about missing Dbus libraries. I can access device over IP/browser.
