From: "sylv-io" <sylv-io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add fqdn to /etc/hosts
Date: Tue, 29 Oct 2019 10:18:46 +0000
Message-ID: <72077.c547350899@nixpkgs.nixlore.dev>
In-Reply-To: <72077@nixpkgs.nixlore.dev>
References: <72077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72077#issuecomment-547350899
X-GitHub-Login: sylv-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case it might be even better to disallow it entirely. Fail if the hostname is not valid.

I just see there are some distros like Fedora, who add the fqdn to the `/etc/hostname` file.
Maybe we should keep it optional, so it does not annoy some users.
