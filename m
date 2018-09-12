From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd: Add thin-provisioning-tools binaries
Date: Wed, 12 Sep 2018 20:37:12 +0000
Message-ID: <46541.c420788854@nixpkgs.nixlore.dev>
In-Reply-To: <46541@nixpkgs.nixlore.dev>
References: <46541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46541#issuecomment-420788854
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should make initrd fully configurable, defaulting to current state. This way if one cares one can strip it down to only what is needed for one's config. We'll have to carve things out of stage1 as well though.
