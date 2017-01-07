From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qualia: init at 1.0.0
Date: Sat, 07 Jan 2017 20:10:17 +0000
Message-ID: <21740.c271106944@nixpkgs.nixlore.dev>
In-Reply-To: <21740@nixpkgs.nixlore.dev>
References: <21740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21740#issuecomment-271106944
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the tests are broken upstream, so enabling custom testing would break the build. Would it be preferable if I close this PR for now and return later when it has been fixed, rather than adding the package with `doCheck = false;`?
