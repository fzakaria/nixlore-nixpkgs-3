From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: Fix build
Date: Sun, 21 Jul 2019 18:18:07 +0000
Message-ID: <65228.r264548480@nixpkgs.nixlore.dev>
In-Reply-To: <65228@nixpkgs.nixlore.dev>
References: <65228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65228#pullrequestreview-264548480
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds now, but how is this binary used?
Nix won't include it in the path there. Does KDE maybe directly look for it at that path?
