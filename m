From: "NickSeagull" <NickSeagull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic-lens not building on OSX
Date: Thu, 14 Mar 2019 18:56:05 +0000
Message-ID: <57636.c473012757@nixpkgs.nixlore.dev>
In-Reply-To: <57636@nixpkgs.nixlore.dev>
References: <57636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57636#issuecomment-473012757
X-GitHub-Login: NickSeagull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, if I override my package set with `hint = self.callHackage "generic-lens" "1.1.0.0" {}` it builds properly. What is causing the library to be patched?
