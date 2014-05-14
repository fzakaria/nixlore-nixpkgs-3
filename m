From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a function "fetchdir"
Date: Wed, 14 May 2014 20:57:26 +0000
Message-ID: <2600.c43136593@nixpkgs.nixlore.dev>
In-Reply-To: <2600@nixpkgs.nixlore.dev>
References: <2600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2600#issuecomment-43136593
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried a plain `fetchurl { url = path/to/source; sha256 = ...; }`? "path/to/source" can be a directory. It seems to do what you describe in the cover letter.
