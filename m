From: "hexop" <hexop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No input devices available
Date: Fri, 15 May 2020 00:11:53 +0000
Message-ID: <80960.c628951001@nixpkgs.nixlore.dev>
In-Reply-To: <80960@nixpkgs.nixlore.dev>
References: <80960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80960#issuecomment-628951001
X-GitHub-Login: hexop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had exactly the same problem, I installed NixOS unstable a week ago on my new laptop and I couldn't get sound to work.
I started reading that [sof](https://github.com/thesofproject/sof/) might be the solution, but it wasn't on nixpkgs. Luckily I found [this thread](https://discourse.nixos.org/t/install-sound-open-firmware/6535) and it says that the pkg.alsa-firmware contains it.
After installing it everything works perfectly, and my WFH is finally saved.
