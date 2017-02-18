From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trytond: init at 4.2.1
Date: Sat, 18 Feb 2017 19:03:29 +0000
Message-ID: <22944.r22644097@nixpkgs.nixlore.dev>
In-Reply-To: <22944@nixpkgs.nixlore.dev>
References: <22944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22944#pullrequestreview-22644097
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Can you put the new Python libraries in `pkgs/development/python-modules/<name>/default.nix` and call them from `python-packages.nix`.
- Are the tests working? And for all different interpreter versions?
