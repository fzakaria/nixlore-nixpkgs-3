From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matplotlib is missing GSettings
Date: Sat, 08 Jul 2023 13:59:10 +0000
Message-ID: <25351.c1627311052@nixpkgs.nixlore.dev>
In-Reply-To: <25351@nixpkgs.nixlore.dev>
References: <25351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25351#issuecomment-1627311052
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some patching to make XDG_DATA_DIRS contain schemas before https://github.com/matplotlib/matplotlib/blob/a861b8af82cc4618e0a631e5eac5b4030b3f04a1/lib/matplotlib/backends/backend_gtk3.py#L340 could help
