From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gspeech: init at 0.9.2
Date: Wed, 06 May 2020 08:40:22 +0000
Message-ID: <86641.c624517575@nixpkgs.nixlore.dev>
In-Reply-To: <86641@nixpkgs.nixlore.dev>
References: <86641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86641#issuecomment-624517575
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `wrapProgram` to create a wrapper in charge of appending the runtime dependencies in the binary $PATH.

For instance: https://github.com/NixOS/nixpkgs/blob/b67bc34d4e3de1e89b8bb7cd6e375ba44f1ae8ca/pkgs/applications/networking/mailreaders/aerc/default.nix#L41

-----------------------

This package is a fork of a fork of a fork. Is there a particular reason not to upstream your changes? Did you try to at least to open a PR upstream?
