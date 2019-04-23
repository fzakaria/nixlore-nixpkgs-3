From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpst: Fix build
Date: Tue, 23 Apr 2019 15:48:12 +0000
Message-ID: <59912.c485861617@nixpkgs.nixlore.dev>
In-Reply-To: <59912@nixpkgs.nixlore.dev>
References: <59912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59912#issuecomment-485861617
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg To enable boost-python it might suffice to use `(boost.override { enablePython = true; })` in the buildinputs.
