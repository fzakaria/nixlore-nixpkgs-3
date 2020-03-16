From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD Radeon RX 5700XT "(EE) No devices detected"
Date: Mon, 16 Mar 2020 20:34:00 +0000
Message-ID: <80815.c599745960@nixpkgs.nixlore.dev>
In-Reply-To: <80815@nixpkgs.nixlore.dev>
References: <80815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80815#issuecomment-599745960
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `services.xserver.videoDrivers = [ "amdgpu" ]` for my RX5700XT machine and I have no issues with that. I think this setting is not the cause of this issue. I would try to flash motherboard as a first thing.
