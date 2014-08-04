From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape cannot open dxf files (missing python-lxml)
Date: Mon, 04 Aug 2014 18:20:02 +0000
Message-ID: <3449.c51097136@nixpkgs.nixlore.dev>
In-Reply-To: <3449@nixpkgs.nixlore.dev>
References: <3449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3449#issuecomment-51097136
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm... inkscape is wrapped to include python-lxml in PYTHONPATH. Why does it fail? Do you have an example .dxf file that triggers this?
