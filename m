From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd: Add thin-provisioning-tools binaries
Date: Thu, 13 Sep 2018 17:02:42 +0000
Message-ID: <46541.c421079266@nixpkgs.nixlore.dev>
In-Reply-To: <46541@nixpkgs.nixlore.dev>
References: <46541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46541#issuecomment-421079266
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only see limited values in making it optional but disabled by default. Most people will keep it then also they do not ever need it. Is it not possible to detect if mdadm or lvm are actually needed?
