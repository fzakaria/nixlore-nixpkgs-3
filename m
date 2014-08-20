From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CUPS system wide client side remote printing.
Date: Wed, 20 Aug 2014 10:00:18 +0000
Message-ID: <2952.c52755896@nixpkgs.nixlore.dev>
In-Reply-To: <2952@nixpkgs.nixlore.dev>
References: <2952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2952#issuecomment-52755896
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description of the clientConf option does not make sense to me. It does not necessarily redirect to remote CUPS daemons - it sets the contents of client.conf.
