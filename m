From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcbor: Fix pkgconfig being placed correctly
Date: Mon, 27 Apr 2020 04:34:56 +0000
Message-ID: <85935.c619710541@nixpkgs.nixlore.dev>
In-Reply-To: <85935@nixpkgs.nixlore.dev>
References: <85935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85935#issuecomment-619710541
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Validated the pcfiles are broken on master and fixed here, thanks for the fix!

It'd be nice if we had some kind of auto-validation for pkg-config files.  I also saw the aws-sdk-cpp pcfiles are broken, also due to cmake issues with upstream's build not being quite right.
