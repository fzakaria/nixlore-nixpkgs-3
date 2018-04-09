From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxcfs: 2.0.8 -> 3.0.0
Date: Mon, 09 Apr 2018 06:38:05 +0000
Message-ID: <37985.c379649536@nixpkgs.nixlore.dev>
In-Reply-To: <37985@nixpkgs.nixlore.dev>
References: <37985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37985#issuecomment-379649536
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the lxcfs module, because `pam_cgfs` is now part of lxc.
