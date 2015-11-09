From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tlp says bluetooth is on
Date: Mon, 09 Nov 2015 13:58:01 +0000
Message-ID: <10921.c155069060@nixpkgs.nixlore.dev>
In-Reply-To: <10921@nixpkgs.nixlore.dev>
References: <10921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10921#issuecomment-155069060
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just use TLP for that -- I can't remember the exact configuration though. Also you can use "systemd-rfkill@hci0" service but I can't remember how exactly, too (I suppose it should just be enabled).
