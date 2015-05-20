From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager VPN support isn't working
Date: Wed, 20 May 2015 11:58:39 +0000
Message-ID: <7908.c103858277@nixpkgs.nixlore.dev>
In-Reply-To: <7908@nixpkgs.nixlore.dev>
References: <7908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7908#issuecomment-103858277
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed in master, please reopen if it's not. When testing, make sure you are really using the new networkmanagerapplet from master. Also remove those vpn plugins from `systemPackages`, it's useless.
