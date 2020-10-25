From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncoid: fix PATH to let it use sudo
Date: Sun, 25 Oct 2020 14:40:36 +0000
Message-ID: <83901.c716158927@nixpkgs.nixlore.dev>
In-Reply-To: <83901@nixpkgs.nixlore.dev>
References: <83901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83901#issuecomment-716158927
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess we could support this configuration, but IMO it is cleaner to use ZFS privilege delegation (#79759).

Agreed, let's go with that.
