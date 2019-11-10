From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qrcode: Fix "No module named pkg_resources" error
Date: Sun, 10 Nov 2019 14:04:35 +0000
Message-ID: <73160.c552197831@nixpkgs.nixlore.dev>
In-Reply-To: <73160@nixpkgs.nixlore.dev>
References: <73160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73160#issuecomment-552197831
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use `cherry-pick -x` when backporting so it contains a reference to the original commit
