From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtutilities: init at 5.13.0
Date: Sat, 13 Jul 2019 17:47:35 +0000
Message-ID: <64570.c511141240@nixpkgs.nixlore.dev>
In-Reply-To: <64570@nixpkgs.nixlore.dev>
References: <64570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64570#issuecomment-511141240
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Ahh, it should just be called under the `mkLibsForQt5 = self: with self; {` since it's just a qt library.
