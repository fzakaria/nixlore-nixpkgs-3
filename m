From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Jellyfin module
Date: Thu, 18 Apr 2019 11:48:37 +0000
Message-ID: <59465.c484471120@nixpkgs.nixlore.dev>
In-Reply-To: <59465@nixpkgs.nixlore.dev>
References: <59465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59465#issuecomment-484471120
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem. Looking good so far.

As a maintainer a simple NixOS test to ensure the service starts would make your life easier.

You should probably also add an assertion that the emby service isn't enabled as the two are mutually exclusive on port binding.
