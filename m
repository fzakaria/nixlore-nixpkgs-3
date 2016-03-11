From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: init at 2.12
Date: Fri, 11 Mar 2016 12:02:56 +0000
Message-ID: <13545.c195341035@nixpkgs.nixlore.dev>
In-Reply-To: <13545@nixpkgs.nixlore.dev>
References: <13545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13545#issuecomment-195341035
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't change the preferred version, just added a preview version. This will eventually become the default version. As you can see in my comment, I deactivated the hydra build for it, too.

I'm using it to build stuff with clojurescript and react native, because with the b3 jit, it's considerably faster than current versions and I thought I'd add it, so people can start playing with it too and start testing referrers with the new version.
