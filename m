From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-checkup: init at 0.2.0
Date: Thu, 24 Oct 2019 16:18:46 +0000
Message-ID: <71919.c545994130@nixpkgs.nixlore.dev>
In-Reply-To: <71919@nixpkgs.nixlore.dev>
References: <71919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71919#issuecomment-545994130
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `nix-build -E '(import ./. {}).pass.withExtensions (ext: with ext; [ pass-checkup ])'`. works great!
