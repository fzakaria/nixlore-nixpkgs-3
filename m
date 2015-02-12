From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Link against lua correctly
Date: Thu, 12 Feb 2015 20:31:59 +0000
Message-ID: <6311.c74146899@nixpkgs.nixlore.dev>
In-Reply-To: <6311@nixpkgs.nixlore.dev>
References: <6311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6311#issuecomment-74146899
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"ld: library not found for -llua" which makes sense since the pkg-config file instructs users to link with `liblua.dylib` which does not exist.
