From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Mobile updates
Date: Wed, 26 Dec 2018 14:12:59 +0000
Message-ID: <50596.c449972062@nixpkgs.nixlore.dev>
In-Reply-To: <50596@nixpkgs.nixlore.dev>
References: <50596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50596#issuecomment-449972062
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. It looks like `adb` per se has Apache2 source, and previously it was provided as a free package (while the SDK itself was unfree). I am trying to keep unfree stuff in a separately controlled user-owned package set and I want adb in a free and root-owned package set. Is it currently possible?
