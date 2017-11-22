From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tzdata: Use hard- instead of symbol-linking
Date: Wed, 22 Nov 2017 09:07:09 +0000
Message-ID: <31560.c346287377@nixpkgs.nixlore.dev>
In-Reply-To: <31560@nixpkgs.nixlore.dev>
References: <31560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31560#issuecomment-346287377
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ubuntu is using symlinking, but without loops. This is better: https://github.com/NixOS/nixpkgs/pull/31560/commits/e75d458f38fc31837aa4141dca314f27db9ee41d
