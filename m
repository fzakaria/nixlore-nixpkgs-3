From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix segfaults when opening dialogs
Date: Thu, 10 Jan 2019 08:03:54 +0000
Message-ID: <53736.c453004616@nixpkgs.nixlore.dev>
In-Reply-To: <53736@nixpkgs.nixlore.dev>
References: <53736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53736#issuecomment-453004616
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be viable to target master, it's a big (7000 all platforms combined) rebuild, but not massive? The bug is quite bad, crashing at least firefox, thunderbird and emacs reliably.
