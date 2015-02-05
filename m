From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: update from 2.7.1 to 2.7.3
Date: Thu, 05 Feb 2015 23:07:35 +0000
Message-ID: <6048.c73149727@nixpkgs.nixlore.dev>
In-Reply-To: <6048@nixpkgs.nixlore.dev>
References: <6048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6048#issuecomment-73149727
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The results from Hydra look fine. There are additional failures compared to trunk, but those appear to be unrelated to this patch, i.e. most failures occur because our revision has an invalid URL for `imagemagick`. I believe this patch can go to `staging`. Does anyone disagree?
