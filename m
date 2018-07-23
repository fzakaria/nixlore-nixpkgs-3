From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support Linux audit subsystem
Date: Mon, 23 Jul 2018 10:03:41 +0000
Message-ID: <11864.c407006171@nixpkgs.nixlore.dev>
In-Reply-To: <11864@nixpkgs.nixlore.dev>
References: <11864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11864#issuecomment-407006171
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks to me as if auditd runs without configuration on NixOS (i.e. no rules by default) and as such it doesn't really do much. If auditd is enabled, it would make sense to have its default configuration to be reasonably safe by default (i.e. lots of logging), preferably linked to a PCI DSS standard and with a documented example in the documentation.
