From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-instaweb is broken
Date: Sun, 06 Jan 2019 11:19:43 +0000
Message-ID: <53491.c451733759@nixpkgs.nixlore.dev>
In-Reply-To: <53491@nixpkgs.nixlore.dev>
References: <53491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53491#issuecomment-451733759
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, ok, I have fixed the path issue, but it still doesn’t work because perl has no CGI module.
