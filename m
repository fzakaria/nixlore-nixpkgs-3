From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Tue, 31 Jul 2018 23:21:06 +0000
Message-ID: <44183.c409398971@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-409398971
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

first bad commit: [fc0b7c984cfd0467cbfb1a24be249ec441da764a] mesa: 18.0.3 -> 18.1.2

I've been testing the whole time with linux-4.17.  I'm just going to try master with mesa 18.0.3 and then dig into mesa changes.
