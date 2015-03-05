From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Thu, 05 Mar 2015 10:15:49 +0000
Message-ID: <3594.c77338931@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-77338931
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually tought that this could happen after i automatically detect platforms on which node packages should be built. The fact is these few exported node packages have a lot of dependencies and recursive dependency avoidance algorithm is not so trivial. So if anyone could propose optimization or we don't export those packages.
