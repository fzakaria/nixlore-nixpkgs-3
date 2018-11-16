From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fprintd : use correct path for read/write configuration
Date: Fri, 16 Nov 2018 22:52:09 +0000
Message-ID: <50478.c439553413@nixpkgs.nixlore.dev>
In-Reply-To: <50478@nixpkgs.nixlore.dev>
References: <50478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50478#issuecomment-439553413
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't the state dir be `/var/lib/fprintd` or it adds it's own postfix?
