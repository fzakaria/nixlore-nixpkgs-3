From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia: expose nvidia_x11_legacy390
Date: Sat, 22 Dec 2018 21:32:12 +0000
Message-ID: <51294.c449598776@nixpkgs.nixlore.dev>
In-Reply-To: <51294@nixpkgs.nixlore.dev>
References: <51294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51294#issuecomment-449598776
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sib-null You also need the following line in your configuration.
```
services.xserver.videoDrivers = [ "nvidia" ];
```
