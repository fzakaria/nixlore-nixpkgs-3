From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Updated qtox to the last version
Date: Tue, 30 Jun 2015 11:59:44 +0000
Message-ID: <8563.c117149840@nixpkgs.nixlore.dev>
In-Reply-To: <8563@nixpkgs.nixlore.dev>
References: <8563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8563#issuecomment-117149840
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akaWolf also please, please, fill `NIX_CFLAGS_COMPILE` with `pkg-config --cflags` before running `qmake` and not hardcoded like you did, as well.
