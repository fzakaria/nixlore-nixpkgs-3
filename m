From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love -> 0.10 added
Date: Sun, 14 Feb 2016 21:19:38 +0000
Message-ID: <12991.c183979081@nixpkgs.nixlore.dev>
In-Reply-To: <12991@nixpkgs.nixlore.dev>
References: <12991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12991#issuecomment-183979081
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile (5 hours ago) a new version 0.10.1 was released. This was added to default.nix instead of 0.10.0. The games created with this lib are kind of specific for that version, and some interesting games don't follow the API upgrades so having multiple versions of LOVE around makes sense. Can't have too much LOVE anyway ;)

Used fetchFromBitbucket instead of direct fetchurl.
