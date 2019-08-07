From: "reanimus" <reanimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase the system user id range
Date: Wed, 07 Aug 2019 18:39:47 +0000
Message-ID: <65698.c519220269@nixpkgs.nixlore.dev>
In-Reply-To: <65698@nixpkgs.nixlore.dev>
References: <65698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65698#issuecomment-519220269
X-GitHub-Login: reanimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, after some discussion in the IRC channel, it looks line roon-server doesn't work with DynamicUser enabled, as the backup mechanism needs to be able to write to a persistent location and DynamicUser would make managing permissions for this directory impossible.
