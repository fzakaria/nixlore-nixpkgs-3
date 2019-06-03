From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.spyder-kernels: 0.4.4 -> 1.0.1
Date: Mon, 03 Jun 2019 07:09:03 +0000
Message-ID: <62542.c498138979@nixpkgs.nixlore.dev>
In-Reply-To: <62542@nixpkgs.nixlore.dev>
References: <62542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62542#issuecomment-498138979
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `spyder-kernels` 1.0.* versions only work with the `spyder` editor 4.* versions, which are still in beta.  The currently packaged `spyder` editor version is 3.3.4.

I'm keeping this PR open so that the bot doesn't try update the package again.
