From: "dustindorroh" <dustindorroh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: seahorse: couldn't add keyring - no such secret collection at path: /
Date: Sat, 11 May 2019 06:37:37 +0000
Message-ID: <14966.c491484684@nixpkgs.nixlore.dev>
In-Reply-To: <14966@nixpkgs.nixlore.dev>
References: <14966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14966#issuecomment-491484684
X-GitHub-Login: dustindorroh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had to remake my key ring directory
```
mkdir ~/.local/share/keyrings
```
