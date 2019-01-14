From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attr: fix issues with 2.4.48
Date: Mon, 14 Jan 2019 22:39:15 +0000
Message-ID: <53946.c454188707@nixpkgs.nixlore.dev>
In-Reply-To: <53946@nixpkgs.nixlore.dev>
References: <53946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53946#issuecomment-454188707
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for info and updates, generally LGTM!

Just a thought: is the list over on #53716 complete? Maybe it's not worth plumbing the shim/symlink over, and we should instead patch/update the packages in question?

Said a different way: How do we avoid this becoming a permanent workaround? The patch will presumably be noticed when it doesn't apply on next version bump, but not sure how to handle the compatibility header.  I suppose it doesn't really hurt anyone/anything .....
