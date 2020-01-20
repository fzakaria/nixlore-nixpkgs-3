From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xss-lock: add patch to allow setting session
Date: Mon, 20 Jan 2020 13:45:27 +0000
Message-ID: <78059.c576281066@nixpkgs.nixlore.dev>
In-Reply-To: <78059@nixpkgs.nixlore.dev>
References: <78059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78059#issuecomment-576281066
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, i changed source to use @xdbob fork. I do not think we need two packages for that, as it's minimal change, that does not break any additional functionality and i think it would be also easier to introduce new changes to this new repo.
