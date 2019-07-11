From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf service: init
Date: Thu, 11 Jul 2019 14:53:33 +0000
Message-ID: <62955.c510520041@nixpkgs.nixlore.dev>
In-Reply-To: <62955@nixpkgs.nixlore.dev>
References: <62955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62955#issuecomment-510520041
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated this PR taking into account changes from https://github.com/NixOS/nixpkgs/pull/61949. Given that `rc-manager` option can and should be determined on NixOS configuration instead I removed it and set it accordingly to whether `resolvconf` is enabled now. @talyz what do you think?
