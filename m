From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Paperwork 1.2.4
Date: Fri, 14 Sep 2018 12:47:44 +0000
Message-ID: <46487.c421347772@nixpkgs.nixlore.dev>
In-Reply-To: <46487@nixpkgs.nixlore.dev>
References: <46487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46487#issuecomment-421347772
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig I just split the first commit as requested.
Regarding paperwork-src: the problem is that it does not belong either to nixpkgs top-level nor to pythonPackages. So I somewhat prefer the current situation. But if you prefer I can move the source to its own attribute.
