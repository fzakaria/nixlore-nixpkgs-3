From: "Wizek" <Wizek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.desktopManager.default ignored
Date: Tue, 23 Feb 2016 23:34:51 +0000
Message-ID: <8352.c187966537@nixpkgs.nixlore.dev>
In-Reply-To: <8352@nixpkgs.nixlore.dev>
References: <8352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8352#issuecomment-187966537
X-GitHub-Login: Wizek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maggesi Shouldn't that be `services.xserver.desktopManager.xfce.enable = true;`?
