From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Tue, 12 Feb 2019 06:22:27 +0000
Message-ID: <45670.c462632078@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-462632078
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you re-issue all the certificates after changing settings/IP/hostname/etc?

btw: well done! system works as expected. There are some issues with using localhost (k8s disallows it for specific services, as well as resolving to ::1 by systemd), so I just created a custom domain in /etc/hosts.
