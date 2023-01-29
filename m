From: "hlovdal" <hlovdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing for multiple users
Date: Sun, 29 Jan 2023 22:19:22 +0000
Message-ID: <31826.c1407785280@nixpkgs.nixlore.dev>
In-Reply-To: <31826@nixpkgs.nixlore.dev>
References: <31826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31826#issuecomment-1407785280
X-GitHub-Login: hlovdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Furthermore, I'd like those services to start at boot-time, i.e. not just when the users log in.

@peti This is possible by enabling "lingering", e.g. [`loginctl enable-linger $USER`](https://www.man7.org/linux/man-pages/man1/loginctl.1.html).
