From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autofs documentation incorrect
Date: Fri, 07 Jul 2017 10:09:49 +0000
Message-ID: <27202.c313642646@nixpkgs.nixlore.dev>
In-Reply-To: <27202@nixpkgs.nixlore.dev>
References: <27202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27202#issuecomment-313642646
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The autofs module looks pretty unmaintained - it hasn't seen a commit since 2012. We should probably just remove it, unless there is some compelling use case that systemd's automount units don't provide.
