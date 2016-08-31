From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DisplayLink driver and module
Date: Wed, 31 Aug 2016 13:38:18 +0000
Message-ID: <18041.c243766382@nixpkgs.nixlore.dev>
In-Reply-To: <18041@nixpkgs.nixlore.dev>
References: <18041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18041#issuecomment-243766382
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It writes to `/tmp/DisplayLinkManager.log` what appears to be a series of base64-encoded lines, but if that's what it is I can't make any sense out of what it decodes to.

The `access("/var/log/displaylink/", W_OK)   = -1 EACCES (Permission denied)` line shows up in the output whether I've previously created a `/var/log/displaylink` directory or not.
