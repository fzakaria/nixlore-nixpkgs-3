From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualBox guest additions won't build *on Hydra*
Date: Mon, 07 Oct 2019 11:47:39 +0000
Message-ID: <70470.c538970704@nixpkgs.nixlore.dev>
In-Reply-To: <70470@nixpkgs.nixlore.dev>
References: <70470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70470#issuecomment-538970704
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this in a VM with a 4TB disk. There must be some overflow or something in the guest additions extractor tool.
