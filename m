From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests fail due to failure to download curl source
Date: Sun, 17 Jul 2016 20:50:46 +0000
Message-ID: <16983.c233203280@nixpkgs.nixlore.dev>
In-Reply-To: <16983@nixpkgs.nixlore.dev>
References: <16983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16983#issuecomment-233203280
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get it -- I've tried to add `libxml2` and `libxslt` but now it wants to build a whole bunch of new stuff (including X.org libraries!). I think I'll run a bisect.

And yes, your patch adding curl is useful -- thanks!
