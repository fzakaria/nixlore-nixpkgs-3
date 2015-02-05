From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: Update to 3.0.4.
Date: Thu, 05 Feb 2015 23:07:45 +0000
Message-ID: <6035.c73149745@nixpkgs.nixlore.dev>
In-Reply-To: <6035@nixpkgs.nixlore.dev>
References: <6035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6035#issuecomment-73149745
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The results from Hydra look fine. There are additional failures compared to trunk, but those appear to be unrelated to this patch, i.e. most failures occur because our revision has an invalid URL for `imagemagick`. I believe this patch can go to `staging`. Does anyone disagree?
