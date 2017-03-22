From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] SDDM closure size
Date: Wed, 22 Mar 2017 14:31:26 +0000
Message-ID: <24205.c288416853@nixpkgs.nixlore.dev>
In-Reply-To: <24205@nixpkgs.nixlore.dev>
References: <24205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24205#issuecomment-288416853
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already done!

As we discussed on that issue, it is probably still pulling more dependencies into the wrapper than strictly necessary, but now they are at least all `out`-outputs that are already part of the system closure for Plasma 5.
