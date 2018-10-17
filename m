From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rambox: fix incorrect sha256
Date: Wed, 17 Oct 2018 06:44:29 +0000
Message-ID: <48606.c430509061@nixpkgs.nixlore.dev>
In-Reply-To: <48606@nixpkgs.nixlore.dev>
References: <48606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48606#issuecomment-430509061
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems some other commits sneaked their way in here. Also, do you know why the sha256 changed? Perhaps we also need to fix the download URL or something to avoid this happening again. Edit: just saw that it's fetchNodeModules. Not sure how to deal with this, but just updating the sha256 whenever it breaks almost certainly isn't a good approach…
