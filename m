From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Fri, 24 May 2019 12:36:54 +0000
Message-ID: <44183.c495607053@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-495607053
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chrissound In case you have a newer AMD card, try adding amdgpu.dc=0 to your kernel parameters
