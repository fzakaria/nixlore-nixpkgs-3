From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build Telegram on unstable
Date: Sun, 21 Jan 2018 15:07:18 +0000
Message-ID: <34010.c359254988@nixpkgs.nixlore.dev>
In-Reply-To: <34010@nixpkgs.nixlore.dev>
References: <34010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34010#issuecomment-359254988
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to git-bisect it was broken due to 75d2a7dc4dd0dc084cbc1b47dc7f6b69566ee35c, but it's already fixed on the current `nixos-unstable` channel (45e47c14bee731f49c0110c4fa19a92833164031 and 5402412b97247bcc0d2b693e159d55d114d1327b). Seems like there where a few Qt changes.

I've managed to bump it to 1.2.1 for now (d1a04efbf7dc593903355e64e8b52cc5a6d00551).
