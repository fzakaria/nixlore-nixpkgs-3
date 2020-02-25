From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Tue, 25 Feb 2020 13:00:42 +0000
Message-ID: <78482.c590854636@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-590854636
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've talked with @ggreif offline that we shouldn't update `llvmPackages_latest` from 9 to 10-rc2. We can update it to 10 when it gets released.

So now this PR just adds `llvmPackages_10` and doesn't change existing attributes. So I'll go ahead and merge it.
