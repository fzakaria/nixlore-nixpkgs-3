From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative configuration of initrd networking
Date: Wed, 10 Feb 2016 12:36:12 +0000
Message-ID: <12800.c182352435@nixpkgs.nixlore.dev>
In-Reply-To: <12800@nixpkgs.nixlore.dev>
References: <12800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12800#issuecomment-182352435
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding 1), we never had `ip=` in a stable branch so I don't think we need to support it.

Regarding 2), it's probably enough to support DHPC and basic static interface configuration.
