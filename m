From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] compton: 0.1_beta2.5 -> 6.2
Date: Mon, 20 May 2019 14:25:26 +0000
Message-ID: <61681.c494009987@nixpkgs.nixlore.dev>
In-Reply-To: <61681@nixpkgs.nixlore.dev>
References: <61681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61681#issuecomment-494009987
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module is using the old `compton` and not `compton-git` by default?
I guess it will be hard to maintain a common module if they start using distinct options...

IMHO we should keep only the maintained fork from `yshui` repo and call it `compton`
It's already the source for compton pkg in Arch / Mageia / Void for example.
