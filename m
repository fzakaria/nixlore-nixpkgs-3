From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cairocffi: v1.0.2 -> v.1.1.0
Date: Mon, 23 Sep 2019 18:31:57 +0000
Message-ID: <69256.c534226651@nixpkgs.nixlore.dev>
In-Reply-To: <69256@nixpkgs.nixlore.dev>
References: <69256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69256#issuecomment-534226651
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw folks, I like to  simplify _LIBS content to  "@cairo@", and try to offer patch to upstream (with fallback to cffi.find_library if it still starts from "@". It can be useful by other distros, where library location is pre-known.
