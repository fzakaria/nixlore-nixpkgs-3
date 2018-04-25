From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Wed, 25 Apr 2018 10:21:15 +0000
Message-ID: <38991.c384238296@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-384238296
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple NixOS module that works around this issue by providing version-specific `LOCALE_ARCHIVE` environment variables is available at https://gist.github.com/peti/2c818d6cb49b0b0f2fd7c300f8386bc3.
