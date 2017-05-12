From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kmail: init at 17.04.0
Date: Fri, 12 May 2017 11:46:35 +0000
Message-ID: <20576.c301055869@nixpkgs.nixlore.dev>
In-Reply-To: <20576@nixpkgs.nixlore.dev>
References: <20576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20576#issuecomment-301055869
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vandenoever It should work with `nix-env -i`. It does depend on some KDE services, but those should be automatically installed by `nix-env`. You may need to run `akonadictl start` before `kmail`; it can start Akonadi itself, but I noticed that the first-run wizard gets confused if KMail has to start Akonadi.
