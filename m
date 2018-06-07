From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim_configurable: custom buildInputs not on PATH
Date: Thu, 07 Jun 2018 21:37:12 +0000
Message-ID: <41613.c395573362@nixpkgs.nixlore.dev>
In-Reply-To: <41613@nixpkgs.nixlore.dev>
References: <41613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41613#issuecomment-395573362
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `buildInputs` is build time only, these won't automatically become available at runtime. 
Support for python modules was added in https://github.com/NixOS/nixpkgs/pull/40920, maybe we should generalise that to also support extra binaries.
