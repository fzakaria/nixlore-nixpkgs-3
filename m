From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munin: refactor package and add nixos service
Date: Sun, 20 Oct 2013 11:44:12 +0000
Message-ID: <1090.c26671414@nixpkgs.nixlore.dev>
In-Reply-To: <1090@nixpkgs.nixlore.dev>
References: <1090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1090#issuecomment-26671414
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric: You seem to be adding a patch called `b8e17cbe73ae4c71b93ff5687ba86db1d0c1f5bd.patch` that is not added to patches in the derivation. And the `adding_servicedir_munin-node.patch` is actually two patches, the second part of it is the same as `b8e17cbe73ae4c71b93ff5687ba86db1d0c1f5bd.patch`. Clean up?
