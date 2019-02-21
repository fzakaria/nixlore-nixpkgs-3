From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update
Date: Thu, 21 Feb 2019 05:55:29 +0000
Message-ID: <55998.c465871846@nixpkgs.nixlore.dev>
In-Reply-To: <55998@nixpkgs.nixlore.dev>
References: <55998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55998#issuecomment-465871846
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not yet but that commit seems not to be the correct one.
When I rebase my PR branch to ca1062e~1 I get the same error.
If I do the same on master branch I get a download for dmd package.
So it's probably something machine specific and I need to redo my bisect because I marked as good when a download was available.
