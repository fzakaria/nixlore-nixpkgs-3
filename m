From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clojure doesn't list all dependencies on classpath
Date: Sun, 18 Feb 2018 19:41:21 +0000
Message-ID: <35136.c366541532@nixpkgs.nixlore.dev>
In-Reply-To: <35136@nixpkgs.nixlore.dev>
References: <35136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35136#issuecomment-366541532
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it's the version bump causing this. Given that this is a critical bug, I think it should be reverted to the last working version, sadly (I think the new version supports Git for fetching deps).
