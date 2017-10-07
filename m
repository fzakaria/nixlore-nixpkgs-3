From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ssh config in nova image
Date: Sat, 07 Oct 2017 09:15:04 +0000
Message-ID: <30182.c334921908@nixpkgs.nixlore.dev>
In-Reply-To: <30182@nixpkgs.nixlore.dev>
References: <30182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30182#issuecomment-334921908
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really want to allow root login with password by default? Is it not encouraged by openstack to deploy ssh keys to the vm image by `cloud-init`? I mean, if somebody really wants to use a password instead it always possible to create a custom nova-image with this setting enabled.
