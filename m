From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable grub debug output by default
Date: Sat, 15 Jun 2019 16:11:09 +0000
Message-ID: <62905.c502379042@nixpkgs.nixlore.dev>
In-Reply-To: <62905@nixpkgs.nixlore.dev>
References: <62905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62905#issuecomment-502379042
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Should we hide the nixos stage1/etc output as well then?

sure (https://github.com/NixOS/nixpkgs/issues/32556)

>The ideal case would be if the eye candy can fall back to showing the failure information on failure.

yes, it would be useful when the system fails to boot. but on NixOS you can just start with previous configuration, so less important than with other distros.
