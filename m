From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `zoom-us` fixes
Date: Tue, 27 Jun 2017 17:57:55 +0000
Message-ID: <26596.c311436606@nixpkgs.nixlore.dev>
In-Reply-To: <26596@nixpkgs.nixlore.dev>
References: <26596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26596#issuecomment-311436606
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan I have `[ vaapiIntel ]` that apparently i forgot to comment out since I'm not using an Intel video card anymore 😄

I'd expect enabling `vaapiVdpau` in a Nvidia system makes sense.
