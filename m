From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infra-arcana: init at unstable-2019-04-22
Date: Mon, 13 May 2019 13:09:06 +0000
Message-ID: <61360.c491815161@nixpkgs.nixlore.dev>
In-Reply-To: <61360@nixpkgs.nixlore.dev>
References: <61360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61360#issuecomment-491815161
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can just let the PR opened. Btw, could be easiest to do a small substitutioninplace with a getenv(XDG_CONFIG_HOME)  ( look i'm also do such thing for stuff i package  https://github.com/ColinPitrat/caprice32/pull/137 ) . If you can point me where is the path, i'll have a look.
