From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrateTests: Fix link order test on darwin
Date: Sat, 28 Mar 2020 23:31:17 +0000
Message-ID: <83616.c605533434@nixpkgs.nixlore.dev>
In-Reply-To: <83616@nixpkgs.nixlore.dev>
References: <83616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83616#issuecomment-605533434
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there are a couple of cases out there, but I've not encountered that before. Presumably things that need this already handle it in their build system making it something we don't really have to worry about.
