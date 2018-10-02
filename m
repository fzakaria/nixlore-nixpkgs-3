From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error when cross-building append-initrd-secrets
Date: Tue, 02 Oct 2018 21:38:39 +0000
Message-ID: <46847.c426439616@nixpkgs.nixlore.dev>
In-Reply-To: <46847@nixpkgs.nixlore.dev>
References: <46847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46847#issuecomment-426439616
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that it's not really a cross build what you're doing. It's just a remote native build (build host == target host).
