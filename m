From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Handbrake 0.9.9
Date: Sun, 18 May 2014 06:33:03 +0000
Message-ID: <2487.c43432665@nixpkgs.nixlore.dev>
In-Reply-To: <2487@nixpkgs.nixlore.dev>
References: <2487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2487#issuecomment-43432665
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I was thinking that I can make the patches optional in the libraries and have handbrake pull in the patched versions. 
Even then most patches seem useful so I think perhaps the ones not changing APIs could remain default?
