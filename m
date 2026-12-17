From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] verus: init at 0.2026.12.06.d8ac11a
Date: Thu, 17 Dec 2026 22:39:26 +0000
Message-ID: <595697.c7823458149@nixpkgs.nixlore.dev>
In-Reply-To: <595697@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#issuecomment-7823458149
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223926.9VunGS_xUQqOaMmNcAJ1obpu-cyAOGqH9pktbtxQexM@z>

> It's simple. more Comments and enable checking. `doCheck = true;` is default for `buildRustPackages`. So, just delete the `doCheck` entry.

It was not simple and deleting the `doCheck` entry was nowhere near enough, but it's enabled now, if you want to check the updated version
