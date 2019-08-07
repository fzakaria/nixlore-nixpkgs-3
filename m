From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add mapDir and mapDirFiles
Date: Wed, 07 Aug 2019 03:39:34 +0000
Message-ID: <63871.c518926796@nixpkgs.nixlore.dev>
In-Reply-To: <63871@nixpkgs.nixlore.dev>
References: <63871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63871#issuecomment-518926796
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't think about this much, mostly note to self: but maybe `filterMapDir` should be changed to `(Path -> String -> (Bool, a)) -> Path -> { Path = a }`
