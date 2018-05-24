From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Apply patches from 2.30 branch
Date: Thu, 24 May 2018 18:15:01 +0000
Message-ID: <41042.c391810427@nixpkgs.nixlore.dev>
In-Reply-To: <41042@nixpkgs.nixlore.dev>
References: <41042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41042#issuecomment-391810427
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably yes but that would also mean that we would need to get all patches in the right order.
I had errors because the original patch couldn't be applied because of the patch for the changelog file.
I would not want to add all patches because it's a lot of work and I guess 2.31 will be released soon.

So in my opinion it's better to patch concrete problems for now.
