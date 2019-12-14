From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Sat, 14 Dec 2019 10:55:18 +0000
Message-ID: <75138.c565706631@nixpkgs.nixlore.dev>
In-Reply-To: <75138@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#issuecomment-565706631
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that upload-system-info was referencing pastebin via a non-nix fixed path, fixed that

It also uses inxi from $PATH. How should that be handled? Include it as a buildInput? Or just add it to the system via the cinnamon nixos module?
