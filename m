From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: 0-unstable-2026-08-14 -> 0-unstable-2026-11-06
Date: Thu, 15 Oct 2026 14:52:52 +0000
Message-ID: <571986.c6195016719@nixpkgs.nixlore.dev>
In-Reply-To: <571986@nixpkgs.nixlore.dev>
References: <571986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571986#issuecomment-6195016719
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261015145252.FxxFbniSDvE5-n0ZqGzG-FTGYiqrF64F4wS2JW-YdLw@z>

Since chromium sped up their release cycle (one major release every two weeks instead of four weeks), we also get twice as many gn bumps. The next chromium major release will take place on Tuesday.

I'll be busy getting the major release going. Feel free to merge this PR on your own. Or don't. It doesn't really matter.

I am wondering if we want to artificially slow down our gn to only update every 4 weeks (like it used to) or even 8 weeks (chromium LTS/electron) to reduce the workload again.
