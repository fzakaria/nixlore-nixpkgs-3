From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: enable z3 support
Date: Wed, 27 May 2020 09:25:16 +0000
Message-ID: <88934.c634541039@nixpkgs.nixlore.dev>
In-Reply-To: <88934@nixpkgs.nixlore.dev>
References: <88934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88934#issuecomment-634541039
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say that the closure size increase is fine here since `cppcheck` is a devtool in the end and the Z3-addition to check expressions is IMHO a nice feature :+1:
