From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add etcd module
Date: Sun, 23 Nov 2014 17:41:45 +0000
Message-ID: <4991.c64126671@nixpkgs.nixlore.dev>
In-Reply-To: <4991@nixpkgs.nixlore.dev>
References: <4991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4991#issuecomment-64126671
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't the postStart use etcdctl as well like in the tests? Removes curl dependency too...
