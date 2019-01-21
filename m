From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative cups configuration
Date: Mon, 21 Jan 2019 09:50:10 +0000
Message-ID: <52776.c456011668@nixpkgs.nixlore.dev>
In-Reply-To: <52776@nixpkgs.nixlore.dev>
References: <52776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52776#issuecomment-456011668
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a half-stateful solution similar to `mysql.ensureDatabases`, which uses `lpadmin` etc. to create the configured printers and force them in the right configuration, without having to touch the deep parts of cups. Works quite well, still have to see how it works on printer driver updates, though. Will pose a PR when that succeeds.
