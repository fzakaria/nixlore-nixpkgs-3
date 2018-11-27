From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 53: qpdf-8.2.1: 1 advisory
Date: Tue, 27 Nov 2018 09:32:17 +0000
Message-ID: <51101.c441989583@nixpkgs.nixlore.dev>
In-Reply-To: <51101@nixpkgs.nixlore.dev>
References: <51101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51101#issuecomment-441989583
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the open [issue](https://github.com/qpdf/qpdf/issues/243) on the project repo it has a cap on 500 levels of recursive calls and then it will abort. Imho we can neglect this issue.
