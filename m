From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine: add initial pulseaudio support
Date: Mon, 04 Jan 2016 17:54:02 +0000
Message-ID: <11927.c168751050@nixpkgs.nixlore.dev>
In-Reply-To: <11927@nixpkgs.nixlore.dev>
References: <11927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11927#issuecomment-168751050
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ikervagyok sorry for getting back late. I can confirm, that, with your change, I can turn off pulseaudio support in wine staging by setting `pulseaudioSupport = false`.
