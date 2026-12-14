From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.datalab-platform: 1.4.1 -> 1.4.3
Date: Mon, 14 Dec 2026 17:07:07 +0000
Message-ID: <599695.c7707241558@nixpkgs.nixlore.dev>
In-Reply-To: <599695@nixpkgs.nixlore.dev>
References: <599695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599695#issuecomment-7707241558
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar #591727 will fix the existing failing build on darwin once it is merged. It is fine merge this pr independent of it because the current build is failing on master for a while for darwin users.
