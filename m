From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Thu, 09 Apr 2020 07:15:46 +0000
Message-ID: <78810.c611371233@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-611371233
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> limit the prune to run for 30 mins

It's possible with TimeoutStartSec in the service unit. By default the timeout is infinity for oneshot services, but it's possible to set a value. Also the unit will be considered failed if the timeout is reached.
