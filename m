From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Mon, 30 Jul 2018 22:32:34 +0000
Message-ID: <44183.c409033535@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-409033535
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mounium I just updated to `master` and I may be seeing the same thing.  kvm works, but the system hangs when I try to start X.  I'm using a 290.  My last working config is linux-4.17.3, and the broken one is 4.17.11.  I'll try bisecting.
