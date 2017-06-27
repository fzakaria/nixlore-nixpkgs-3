From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Tue, 27 Jun 2017 08:41:55 +0000
Message-ID: <24711.c311293126@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-311293126
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rubenmoor I have a very similar laptop (Clevo P651RE). I haven't gotten bumblebee to work (for using hybrid graphics), so I've configured the BIOS to use the discrete GPU instead and that works fine with the nvidia driver. If you have g-sync, then you need to use the discrete GPU for that.
