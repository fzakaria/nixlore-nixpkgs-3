From: "waxlamp" <waxlamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brother HL-L2390 prints as if set to A4 when set to letter
Date: Mon, 28 Jan 2019 15:21:09 +0000
Message-ID: <53027.c458172884@nixpkgs.nixlore.dev>
In-Reply-To: <53027@nixpkgs.nixlore.dev>
References: <53027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53027#issuecomment-458172884
X-GitHub-Login: waxlamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I wasn't very clear about this: using `lpd -o` did NOT work for me, nor did changing default options for paper size via the CUPS interface. What did work was the sed hack. I know next to nothing about printer drivers but the sed hack makes me think that the A4 size is for whatever reason hard-coded into the script and therefore ignores runtime options.
