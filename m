From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeoffice: init at 966
Date: Tue, 20 Aug 2019 23:34:11 +0000
Message-ID: <67105.c523235282@nixpkgs.nixlore.dev>
In-Reply-To: <67105@nixpkgs.nixlore.dev>
References: <67105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67105#issuecomment-523235282
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do the wm classes have to be two-letter combos? Is there a reason to not name them, for example, `planmaker`, `presentations`, and `textmaker`?

Or, maybe prefix the class names with `freeoffice` (in case `presentations`, or one of the two-letter combos, is already used)?
