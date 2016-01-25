From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: make ctrl-alt-del target configurable.
Date: Mon, 25 Jan 2016 17:37:12 +0000
Message-ID: <12612.c174597530@nixpkgs.nixlore.dev>
In-Reply-To: <12612@nixpkgs.nixlore.dev>
References: <12612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12612#issuecomment-174597530
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't defining `systemd.targets.ctrl-alt-del` work? That would be preferrable since it wouldn't involve having a special option just for this.
