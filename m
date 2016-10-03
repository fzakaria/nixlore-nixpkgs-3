From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] help2man: fix hash
Date: Mon, 03 Oct 2016 16:58:05 +0000
Message-ID: <19199.c251161916@nixpkgs.nixlore.dev>
In-Reply-To: <19199@nixpkgs.nixlore.dev>
References: <19199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19199#issuecomment-251161916
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Warning:** I've experienced this failure relatively early when upgrading from the `release-16.03` branch to `release-16.09`, which probably means this may cause a mass rebuild (I'm not sure how to check this locally, considering I'm already doing a mass rebuild for another reason?). If so, this may have to go into the `staging` and `staging-16.09` branches first.
