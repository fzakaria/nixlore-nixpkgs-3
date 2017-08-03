From: "vinymeuh" <vinymeuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc-arm-embedded: 5-2016-q2-update -> 6-2017-q2-update
Date: Thu, 03 Aug 2017 16:59:01 +0000
Message-ID: <27856.c320029192@nixpkgs.nixlore.dev>
In-Reply-To: <27856@nixpkgs.nixlore.dev>
References: <27856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27856#issuecomment-320029192
X-GitHub-Login: vinymeuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes you are right, no make a big difference so better to keep it simple.
I corrected a bug too on the use of patchelf to set rpath for libraries
