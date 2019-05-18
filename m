From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: --disable-rubygems for baseruby
Date: Sat, 18 May 2019 21:03:29 +0000
Message-ID: <61684.c493707099@nixpkgs.nixlore.dev>
In-Reply-To: <61684@nixpkgs.nixlore.dev>
References: <61684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61684#issuecomment-493707099
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alyssais Thanks for your fix. Just so that I can test properly, can you please confirm that your fix is another solution to what I suggested (i.e. removing the `--destdir`) as a temporary workaround?

Yes, I believe so. Except this keeps the cross-build working as well,
and so I intend this change to be permanent.
