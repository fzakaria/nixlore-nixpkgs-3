From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notational-fzf-vim: patch plugin to fix missing runtime dependency
Date: Sun, 23 Feb 2020 23:52:37 +0000
Message-ID: <80657.r363133771@nixpkgs.nixlore.dev>
In-Reply-To: <80657@nixpkgs.nixlore.dev>
References: <80657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80657#pullrequestreview-363133771
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. Though keep in mind that this fix is pretty brittle, which is why appending to PATH is somewhat nicer. Still, this is a clear improvement and can be merged if @jonringer agrees.

Reviewed-by: timokau <timokau@users.noreply.github.com>
