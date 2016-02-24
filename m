From: "knupfer" <knupfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add nginxModules.brotli
Date: Wed, 24 Feb 2016 07:36:23 +0000
Message-ID: <12525.c188125324@nixpkgs.nixlore.dev>
In-Reply-To: <12525@nixpkgs.nixlore.dev>
References: <12525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12525#issuecomment-188125324
X-GitHub-Login: knupfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, without it libbrotli doesn't compile. I would suggest that we use simply only the most recent brotli. The old version is as well a beta version, so it wouldn't be "unstabler".
