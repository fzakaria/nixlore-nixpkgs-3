From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Fri, 15 Jun 2018 18:58:27 +0000
Message-ID: <42075.c397713212@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-397713212
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a fun error over here when attempting to install Battlefield 1 using the Wine runner.
![image](https://user-images.githubusercontent.com/6174343/41484907-78685590-70ac-11e8-9b77-9cf83a32f8a1.png)

Looks like we probably need an shasum utilitiy in order for the verification of downloaded files.
