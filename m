From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenVPN on 16.03-beta fails because it can't ask for a password.
Date: Wed, 30 Mar 2016 17:09:34 +0000
Message-ID: <13991.c203532244@nixpkgs.nixlore.dev>
In-Reply-To: <13991@nixpkgs.nixlore.dev>
References: <13991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13991#issuecomment-203532244
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears this can be fixed by backporting 38afa836b3d9eba56a4686ff81980b98921130e2 to 16.03.
