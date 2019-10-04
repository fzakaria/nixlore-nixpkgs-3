From: "Vourhey" <Vourhey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RaspberryPi 3 aarch64 image doesn't boot
Date: Fri, 04 Oct 2019 17:30:31 +0000
Message-ID: <70320.c538490037@nixpkgs.nixlore.dev>
In-Reply-To: <70320@nixpkgs.nixlore.dev>
References: <70320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70320#issuecomment-538490037
X-GitHub-Login: Vourhey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I tried to use the latest image as @markuskowa suggested and saw the same
I also added `console=ttyS1,115200n8` but it didn't help. Unfortunately I can't connect the board via ethernet cabble so my only option is to use UART -> USB cabble. 

The green LED on the board constantly blinks 2 times in a row. I checked the sd card with this [tool](https://github.com/AltraMayor/f3) and it showed 0 errors
