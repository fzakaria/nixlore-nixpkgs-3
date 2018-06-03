From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5: all menus gone after upgrade
Date: Sun, 03 Jun 2018 17:17:06 +0000
Message-ID: <41416.c394176868@nixpkgs.nixlore.dev>
In-Reply-To: <41416@nixpkgs.nixlore.dev>
References: <41416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41416#issuecomment-394176868
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A reboot as opposed to just a `systemctl restart display-manager.service` was a workaround for me.
