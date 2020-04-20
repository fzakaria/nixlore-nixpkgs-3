From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstan: Building models fills up /run/user/1000, then fails
Date: Mon, 20 Apr 2020 19:10:11 +0000
Message-ID: <85590.c616752271@nixpkgs.nixlore.dev>
In-Reply-To: <85590@nixpkgs.nixlore.dev>
References: <85590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85590#issuecomment-616752271
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could set TMPDIR environment variable to point someplace with enough disk space. This doesn't look like a nixpkgs/NixOS issue. Perhaps you should discuss this with upstream for a proper solution.
