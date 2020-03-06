From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD Radeon RX 5700XT "(EE) No devices detected"
Date: Fri, 06 Mar 2020 06:47:48 +0000
Message-ID: <80815.c595626069@nixpkgs.nixlore.dev>
In-Reply-To: <80815@nixpkgs.nixlore.dev>
References: <80815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80815#issuecomment-595626069
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@billksun Thanks for taking the time to think about this. I have tried with `videoDrivers = []` and that also didn't work.

I'll try to think of a way to eliminate the motherboard as a potential fault. The Nvidia card had initially worked with this board and then mysteriously stopped working at some point -- could also point to a hardware fault, and to that fault being in the board if it affects the Radeon too.
