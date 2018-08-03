From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Fri, 03 Aug 2018 18:27:46 +0000
Message-ID: <44183.c410338316@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-410338316
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I suppose it will be best.  AFAIK major mesa updates used to work mostly without problems (reported back), but apparently the current workflow isn't good anymore.

For example, we can now create `mesa_drivers_18_1` (which will keep it in cache, too), and a PR to switch the default which can serve as a thread for interested testers.
