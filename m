From: "pukkamustard" <pukkamustard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: init at 1.0.0
Date: Mon, 06 May 2019 11:31:19 +0000
Message-ID: <56430.c489588803@nixpkgs.nixlore.dev>
In-Reply-To: <56430@nixpkgs.nixlore.dev>
References: <56430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56430#issuecomment-489588803
X-GitHub-Login: pukkamustard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you remove /gnu/store and /lib/guix and then rebuilt NixOS?

No, I didn't. And yup, after removing `/gnu/store` and `/var/guix` I don't get the locale warning any more.
