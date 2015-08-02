From: "eskimor" <eskimor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Provide users.setupHomeScript option
Date: Sun, 02 Aug 2015 20:24:41 +0000
Message-ID: <9073.c127066511@nixpkgs.nixlore.dev>
In-Reply-To: <9073@nixpkgs.nixlore.dev>
References: <9073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9073#issuecomment-127066511
X-GitHub-Login: eskimor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I settled with initialHomeSetup and made a little improvement: The implementation now takes care that the created files have the right owner and group.
