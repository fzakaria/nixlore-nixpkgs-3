From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 17.10 -> 17.40
Date: Wed, 10 Jan 2018 19:46:48 +0000
Message-ID: <33685.c356715414@nixpkgs.nixlore.dev>
In-Reply-To: <33685@nixpkgs.nixlore.dev>
References: <33685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33685#issuecomment-356715414
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On an R9 380 it results in a black screen. Logging in with ssh tells me that the video card indeed uses amdgpu, but I can't really find anything in journalctl why wouldn't there be anything to display, the same for me as with other versions of amdgpu-pro on nixos. 
Here is the diff of amdgpu and amdgpu-pro (on different kernel) `journalctl -b -p 4 -o cat`:  https://gist.github.com/Mounium/7b270f4939ec4b83010b97f16363bd38
