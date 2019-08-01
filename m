From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpx-viewer: avoid generating a mime database
Date: Thu, 01 Aug 2019 01:52:59 +0000
Message-ID: <65656.r269362626@nixpkgs.nixlore.dev>
In-Reply-To: <65656@nixpkgs.nixlore.dev>
References: <65656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65656#pullrequestreview-269362626
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yes @layus you are correct in that these databases shouldn't be generated inside these types
of packages.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
