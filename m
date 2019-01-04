From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closures of cross packages include build packages
Date: Fri, 04 Jan 2019 22:42:52 +0000
Message-ID: <53424.c451590756@nixpkgs.nixlore.dev>
In-Reply-To: <53424@nixpkgs.nixlore.dev>
References: <53424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53424#issuecomment-451590756
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known issue. This requires tracking what packages don't clean up their references. As there are potential a lot (cross-compiling hasn't gotten much attention yet) I don't see much point in keeping an issue open for it so I am closing it (for now).
