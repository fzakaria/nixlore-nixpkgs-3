From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix kernel oops on boot due to bug in i2c driver.
Date: Wed, 24 Apr 2019 18:15:38 +0000
Message-ID: <60172.c486366922@nixpkgs.nixlore.dev>
In-Reply-To: <60172@nixpkgs.nixlore.dev>
References: <60172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60172#issuecomment-486366922
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I sure hope that defining `kernelPatches` this way doesn't accidentally result in any other patches being ignored.
