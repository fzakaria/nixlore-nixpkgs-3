From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add fqdn to /etc/hosts
Date: Tue, 29 Oct 2019 09:59:52 +0000
Message-ID: <72077.c547343710@nixpkgs.nixlore.dev>
In-Reply-To: <72077@nixpkgs.nixlore.dev>
References: <72077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72077#issuecomment-547343710
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case it might be even better to disallow it entirely. Fail if the hostname is not valid.
