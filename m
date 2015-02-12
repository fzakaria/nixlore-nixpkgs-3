From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Link against lua correctly
Date: Thu, 12 Feb 2015 21:13:24 +0000
Message-ID: <6311.c74153796@nixpkgs.nixlore.dev>
In-Reply-To: <6311@nixpkgs.nixlore.dev>
References: <6311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6311#issuecomment-74153796
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lua build system produces non-numbered object files on Linux, just not on Darwin.
