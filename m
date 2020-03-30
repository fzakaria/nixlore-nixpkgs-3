From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rasdaemon: init at 0.6.4
Date: Mon, 30 Mar 2020 08:59:49 +0000
Message-ID: <73149.c605873198@nixpkgs.nixlore.dev>
In-Reply-To: <73149@nixpkgs.nixlore.dev>
References: <73149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73149#issuecomment-605873198
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've had a go at cleaning this up a bit [here](https://github.com/Evils-Devils/nixpkgs/tree/rasdaemon)
(i'm not sure it's a good practice to have `maintainer-list.nix` entry authored by someone that is not the maintainer being added but this should be a separate commit)
handling `/etc/ras/dimm_labels.d` with the module is a bit tricky without expected content so i've left that as a TODO
maybe we can find someone with a supported Dell machine for that?
testing the module would probably require compiling a custom kernel and packaging of the error injection tools, that's probably worth it, but a bit more work/research than i'm currently willing to put in
