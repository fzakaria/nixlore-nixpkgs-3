From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: add darwin support
Date: Wed, 30 Mar 2016 20:27:20 +0000
Message-ID: <14284.c203619190@nixpkgs.nixlore.dev>
In-Reply-To: <14284@nixpkgs.nixlore.dev>
References: <14284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14284#issuecomment-203619190
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if some darwin-capable contributor took this, as I've never used a darwin machine so I don't know much about such stuff and can't even test building. The related problem is that this PR probably can't even be built atop master where even libX11 still won't build on darwin...
