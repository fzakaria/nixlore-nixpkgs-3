From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql: Move socket dir to /run/postgresql
Date: Wed, 03 Jul 2019 07:07:46 +0000
Message-ID: <57677.c507969190@nixpkgs.nixlore.dev>
In-Reply-To: <57677@nixpkgs.nixlore.dev>
References: <57677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57677#issuecomment-507969190
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 true, but outside NixOS it is easy fixable with `-h /tmp` in client CLI arg, and `-k /tmp` server CLI arg. I agree this is less convenient, but sharing sockets through /tmp isn't generally safe in multiuser setup.
