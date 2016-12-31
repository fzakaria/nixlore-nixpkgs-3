From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdgpu-pro: 16.40 -> 16.50
Date: Sat, 31 Dec 2016 04:52:15 +0000
Message-ID: <21502.c269849443@nixpkgs.nixlore.dev>
In-Reply-To: <21502@nixpkgs.nixlore.dev>
References: <21502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21502#issuecomment-269849443
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my machine, yeah, GL seems to be more stable with 16.40, but vdpau is more stable with 16.50.

Also on 16.40 I couldn't even boot with amdgpu.dal=1 (the default), but it seems to be usable on 16.50.

It would be great if someone could try this on a Polaris GPU or at least something other than CI.  Mine's pretty old, and if this is usable for newer GPUs then it might be worth merging.
