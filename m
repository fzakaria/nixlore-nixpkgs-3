From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse: allow user configuration of fuse.conf
Date: Sun, 30 Dec 2018 19:31:30 +0000
Message-ID: <53074.c450581641@nixpkgs.nixlore.dev>
In-Reply-To: <53074@nixpkgs.nixlore.dev>
References: <53074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53074#issuecomment-450581641
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't fuse read /etc/fuse.conf, the system-wide config file? What are the consequences of defaulting to user allow other?
