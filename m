From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I need to override init= for systemd-bootchart
Date: Thu, 08 Sep 2016 17:54:29 +0000
Message-ID: <18445.c245682451@nixpkgs.nixlore.dev>
In-Reply-To: <18445@nixpkgs.nixlore.dev>
References: <18445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18445#issuecomment-245682451
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have a look at #16930 #16902
Especially https://github.com/NixOS/nixpkgs/pull/16930/commits/df9c91c3acb36afd3140e3416ef7ddca9b4090ba

There were security concerns considering the kernel configuration that is needed for systemd bootchart..
