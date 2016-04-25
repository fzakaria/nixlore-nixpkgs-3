From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numpy: add version 1.9
Date: Mon, 25 Apr 2016 17:11:26 +0000
Message-ID: <14976.c214445852@nixpkgs.nixlore.dev>
In-Reply-To: <14976@nixpkgs.nixlore.dev>
References: <14976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14976#issuecomment-214445852
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that redundant libraries should only be kept if two programs have conflicting requirements. Most programs should have at most two versions in case there are major incompatibilities and users need time to migrate their data. The only exception would be compilers which can have N versions where N is the number of major.minor versions.
