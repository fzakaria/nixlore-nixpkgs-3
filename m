From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: module openvpn: Document @-symbol usage in ExecStart
Date: Thu, 02 Aug 2018 18:14:10 +0000
Message-ID: <44374.c410019717@nixpkgs.nixlore.dev>
In-Reply-To: <44374@nixpkgs.nixlore.dev>
References: <44374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44374#issuecomment-410019717
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See `ExecStart=` in `systemd.service(5)`: https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStart=
