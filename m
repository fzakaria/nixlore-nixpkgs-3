From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: 5.4.0 -> 5.5.0
Date: Wed, 01 Nov 2017 18:47:07 +0000
Message-ID: <31088.c341202153@nixpkgs.nixlore.dev>
In-Reply-To: <31088@nixpkgs.nixlore.dev>
References: <31088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31088#issuecomment-341202153
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This rebuilds just 38 packages, but `dmd` is one of them and at the moment it can not be tested: https://github.com/NixOS/nixpkgs/pull/31004#issuecomment-341053183
