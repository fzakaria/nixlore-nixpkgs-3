From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Linux kernel: enable CONFIG_CHECKPOINT_RESTORE
Date: Wed, 03 Sep 2014 08:24:14 +0000
Message-ID: <3545.c54265776@nixpkgs.nixlore.dev>
In-Reply-To: <3545@nixpkgs.nixlore.dev>
References: <3545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3545#issuecomment-54265776
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CONFIG_EXPERT was once called CONFIG_EMBEDDED, which explains why it does more than just enable some expert options.
