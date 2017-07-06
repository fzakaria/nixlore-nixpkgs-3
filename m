From: "jarry9" <jarry9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What is the difference between wrapped and unwrapped packages? (Firefox e.g.)
Date: Thu, 06 Jul 2017 17:37:56 +0000
Message-ID: <27164.c313466818@nixpkgs.nixlore.dev>
In-Reply-To: <27164@nixpkgs.nixlore.dev>
References: <27164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27164#issuecomment-313466818
X-GitHub-Login: jarry9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon maybe I asked it wrong..

The output of command is below: nix-env -qaP | grep firefox

nixpkgs.esteidfirefoxplugin                                       esteidfirefoxplugin-3.12.1.1142
nixpkgs.faust2firefox                                             faust2firefox-2.1.0
nixpkgs.firefox-esr                                               firefox-52.2.0esr
nixpkgs.firefox-esr-wrapper                                       firefox-52.2.0esr
nixpkgs.firefox                                                   firefox-54.0
nixpkgs.firefox-wrapper                                           firefox-54.0
nixpkgs.firefoxWrapper                                            firefox-54.0
nixpkgs.firefox-esr-unwrapped                                     firefox-esr-unwrapped-52.2.0esr
nixpkgs.firefox-unwrapped                                         firefox-unwrapped-54.0
nixpkgs.firefoxPackages.tor-browser                               tor-browser-unwrapped-6.5.2

All these lines are package ID's. So I can install any of them one by one. But I could not understand what is exactly "unwrapped", "wrapper" keywords..

Thank you
