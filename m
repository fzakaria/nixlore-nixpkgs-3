From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: Hide useless errors when waiting for zpool to be ready
Date: Thu, 18 Oct 2018 08:51:25 +0000
Message-ID: <48546.c430928765@nixpkgs.nixlore.dev>
In-Reply-To: <48546@nixpkgs.nixlore.dev>
References: <48546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48546#issuecomment-430928765
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like it! I don't think it looks terribly heavyweight, and it's very clear to read and extend. I'm wondering if tmp is the right place here, maybe someone else can chime in on that.
