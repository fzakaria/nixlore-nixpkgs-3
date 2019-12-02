From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos new install autov@tty1.service fails
Date: Mon, 02 Dec 2019 10:30:28 +0000
Message-ID: <74825.c560334809@nixpkgs.nixlore.dev>
In-Reply-To: <74825@nixpkgs.nixlore.dev>
References: <74825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74825#issuecomment-560334809
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it looks like I should have a getty@.service which has overrides autovt@.service has not
