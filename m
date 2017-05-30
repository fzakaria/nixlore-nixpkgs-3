From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newgrp in nix-shell gives "setgid: Operation not permitted"
Date: Tue, 30 May 2017 13:58:31 +0000
Message-ID: <20262.c304886750@nixpkgs.nixlore.dev>
In-Reply-To: <20262@nixpkgs.nixlore.dev>
References: <20262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20262#issuecomment-304886750
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related issue: https://github.com/NixOS/nix/issues/1037

I think there needs to be better ergonomics with regards to developing applications that make use of setuid programs inside a nix-shell.
