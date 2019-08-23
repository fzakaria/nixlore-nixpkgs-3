From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages.gtop: init at 1.0.0
Date: Fri, 23 Aug 2019 13:21:31 +0000
Message-ID: <65306.r278994277@nixpkgs.nixlore.dev>
In-Reply-To: <65306@nixpkgs.nixlore.dev>
References: <65306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65306#pullrequestreview-278994277
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Because this is a program for end users: can you also add `inherit (nodePackages) gtop;` to all-packages.nix?
