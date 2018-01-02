From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchShebangs: preserve times, resolves #33084
Date: Tue, 02 Jan 2018 17:24:03 +0000
Message-ID: <33281.c354821284@nixpkgs.nixlore.dev>
In-Reply-To: <33281@nixpkgs.nixlore.dev>
References: <33281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33281#issuecomment-354821284
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found `patchShebangs` to introduce a certain overhead, when scanning through big packages.
How does this change affect build time?
