From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] effitask: init at 1.4.0
Date: Tue, 07 Apr 2020 11:13:53 +0000
Message-ID: <84291.c610326744@nixpkgs.nixlore.dev>
In-Reply-To: <84291@nixpkgs.nixlore.dev>
References: <84291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84291#issuecomment-610326744
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect there were some changes pertaining to cargo-vendor. Stable still contains `cargo-vendor` while master has dropped it for the builtin support in `cargo` version `1.37`.
