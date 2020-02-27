From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anydesk 5.2.2 fails to start
Date: Thu, 27 Feb 2020 00:41:07 +0000
Message-ID: <81074.c591717591@nixpkgs.nixlore.dev>
In-Reply-To: <81074@nixpkgs.nixlore.dev>
References: <81074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81074#issuecomment-591717591
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found the issue. It was related to my video driver configurations. I have an intel and a nvidia GPU on my laptop. Removing the nvidia driver from my list of drivers fixed the issue!
