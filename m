From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: build the whole tree of directories to pathsToLink
Date: Sun, 10 Jul 2016 17:42:44 +0000
Message-ID: <16828.c231601228@nixpkgs.nixlore.dev>
In-Reply-To: <16828@nixpkgs.nixlore.dev>
References: <16828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16828#issuecomment-231601228
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this on current staging -- it results in a working system with no regression visible. I think we can merge this, but I'm not sure whether we want it in the current pack of staging patches or should wait till the next.

cc @vcunat as one who'll most likely start staging evaluation and looked through recent patches.
