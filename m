From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metals: init at 0.3.2
Date: Tue, 26 Mar 2019 13:56:15 +0000
Message-ID: <51988.c476651926@nixpkgs.nixlore.dev>
In-Reply-To: <51988@nixpkgs.nixlore.dev>
References: <51988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51988#issuecomment-476651926
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the [official instructions](https://scalameta.org/metals/docs/editors/overview.html) seem to be to generate separate `metals-$EDITOR` scripts for each editor, how about [if the derivation generates them all](https://gist.github.com/liff/21884bcb09dabe7512e7bbb6c723a210)?
