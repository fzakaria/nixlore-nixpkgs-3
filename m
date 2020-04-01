From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Per RFC45, remove all unquoted URLs
Date: Wed, 01 Apr 2020 21:45:15 +0000
Message-ID: <83909.c607505640@nixpkgs.nixlore.dev>
In-Reply-To: <83909@nixpkgs.nixlore.dev>
References: <83909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83909#issuecomment-607505640
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One question I have is how do we verify the diff? Perhaps some (automated) looking at the patch and validating the diff comes down to the addition of two `"`s?
