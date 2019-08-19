From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Mon, 19 Aug 2019 10:03:19 +0000
Message-ID: <66762.c522501693@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522501693
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you use a python without tls support in a docker container? I would quickly run into problems when communicating with external services.

No, I wouldn't. But these changes would make it a lot easier to override and add back tls/openssl, than it would to do all the closure minification myself.
