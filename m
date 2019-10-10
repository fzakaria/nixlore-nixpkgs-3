From: "Vourhey" <Vourhey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RaspberryPi 3 aarch64 image doesn't boot
Date: Thu, 10 Oct 2019 09:34:51 +0000
Message-ID: <70320.c540486065@nixpkgs.nixlore.dev>
In-Reply-To: <70320@nixpkgs.nixlore.dev>
References: <70320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70320#issuecomment-540486065
X-GitHub-Login: Vourhey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, thanks, I finally got the output from the UART by adding `console=ttyS1,115200n8`. That's wierd, at the beginning it didn't work
