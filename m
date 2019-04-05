From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu-pro no longer works on unstable
Date: Fri, 05 Apr 2019 19:44:17 +0000
Message-ID: <33619.c480399574@nixpkgs.nixlore.dev>
In-Reply-To: <33619@nixpkgs.nixlore.dev>
References: <33619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33619#issuecomment-480399574
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On unstable the default kernel is relatively new (4.19), and our current amdgpu-pro won't build against that.  It doesn't build even against 4.14 for me, but it does with 4.9.  I suppose it will be never-ending fight, as apparently AMD can't/won't keep pace and it's a bit under-maintained on NixOS side, too.
