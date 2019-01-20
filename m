From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incorrect hostname --fqdn
Date: Sun, 20 Jan 2019 22:07:00 +0000
Message-ID: <10183.c455906992@nixpkgs.nixlore.dev>
In-Reply-To: <10183@nixpkgs.nixlore.dev>
References: <10183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10183#issuecomment-455906992
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An easier change than modifying nsswitch.conf appears to be to use systemd-resolved. The networking.hosts stuff from before is still required, though.
