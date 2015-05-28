From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh authentification passphrase request
Date: Thu, 28 May 2015 09:52:38 +0000
Message-ID: <8028.c106252972@nixpkgs.nixlore.dev>
In-Reply-To: <8028@nixpkgs.nixlore.dev>
References: <8028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8028#issuecomment-106252972
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, `$SSH_ASKPASS` is supposed to only be invoked if ssh is not connected to a terminal. That's the behaviour in 14.12, in any case.
