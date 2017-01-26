From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB install failure on recent master
Date: Thu, 26 Jan 2017 00:10:44 +0000
Message-ID: <21830.c275273132@nixpkgs.nixlore.dev>
In-Reply-To: <21830@nixpkgs.nixlore.dev>
References: <21830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21830#issuecomment-275273132
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have grub on an encrypted partition and have `boot.grub.enableCryptodisk = true;`?
