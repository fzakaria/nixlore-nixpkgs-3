From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system-config-printer can't find urllib3
Date: Fri, 20 Oct 2017 12:44:59 +0000
Message-ID: <30596.c338196154@nixpkgs.nixlore.dev>
In-Reply-To: <30596@nixpkgs.nixlore.dev>
References: <30596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30596#issuecomment-338196154
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto you would need to recurse into the Python dependencies.

Could you test https://github.com/NixOS/nixpkgs/pull/30606? Note that it requires some rebuilding...
