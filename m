From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prosody: add user/group options, fix pidfile path
Date: Thu, 12 Apr 2018 17:07:42 +0000
Message-ID: <38820.r111711604@nixpkgs.nixlore.dev>
In-Reply-To: <38820@nixpkgs.nixlore.dev>
References: <38820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38820#pullrequestreview-111711604
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! Works for me, `nixos/prosody: fix pidfile path` change fixed working when `dataDir` is put under home directory, say `/home/user/prosody`. Before there was an error `Couldn't write pidfile at /home/gnidorah/prosody/prosody.pid; /home/gnidorah/prosody/prosody.pid: Permission denied`

Reviewed-by: ghost <ghost@users.noreply.github.com>
