From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aucatctl: init at 0.1
Date: Sun, 15 Mar 2020 00:22:13 +0000
Message-ID: <82556.c599151353@nixpkgs.nixlore.dev>
In-Reply-To: <82556@nixpkgs.nixlore.dev>
References: <82556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82556#issuecomment-599151353
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for reviewing this!

I went ahead and applied your suggestions related to the operating system support. You are correct, I made a mistake in the prePatch being only for Linux. The new commit should address this, with `PREFIX` being set regardless of the operating system.
