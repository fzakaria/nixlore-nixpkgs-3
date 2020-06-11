From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: non-existent dir inserted in PATH from /etc/profile
Date: Thu, 11 Jun 2020 07:51:12 +0000
Message-ID: <37912.c642476772@nixpkgs.nixlore.dev>
In-Reply-To: <37912@nixpkgs.nixlore.dev>
References: <37912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37912#issuecomment-642476772
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved! You need to add `environment.homeBinInPath = true;` to configuration.nix, et voila!
