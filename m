From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package update: papis
Date: Tue, 29 Jan 2019 13:35:02 +0000
Message-ID: <54821.c458541382@nixpkgs.nixlore.dev>
In-Reply-To: <54821@nixpkgs.nixlore.dev>
References: <54821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54821#issuecomment-458541382
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the dateparser test failures, there are https://github.com/scrapinghub/dateparser/issues/489, https://github.com/scrapinghub/dateparser/issues/490 and https://github.com/scrapinghub/dateparser/pull/493.
We can build papis using `python36` as long as these are not resolved.
