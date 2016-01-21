From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkt: 0.14.0 -> 0.15.0
Date: Thu, 21 Jan 2016 21:27:12 +0000
Message-ID: <12323.c173712689@nixpkgs.nixlore.dev>
In-Reply-To: <12323@nixpkgs.nixlore.dev>
References: <12323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12323#issuecomment-173712689
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I take it Go doesn't have pkgconfig or similar tracking of dependencies? If it just loads systemd library at run time, then it has the same problem as Python and I see no better way than your approach.
