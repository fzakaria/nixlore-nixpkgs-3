From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: 1.15.0 -> 1.17.0
Date: Thu, 01 Jun 2017 13:30:46 +0000
Message-ID: <26275.c305493625@nixpkgs.nixlore.dev>
In-Reply-To: <26275@nixpkgs.nixlore.dev>
References: <26275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26275#issuecomment-305493625
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed that, now it seems only gdb-based tests are failing. Do we expect our gdb 7.12 to be able to handle rust binaries correctly?

Here's the relevant output from the tests https://gist.github.com/anderspapitto/3694385734d7b46d06895270cacf8411
