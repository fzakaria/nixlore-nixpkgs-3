From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: add module option to set users profile picture
Date: Sun, 06 Oct 2019 12:27:21 +0000
Message-ID: <70492.c538742318@nixpkgs.nixlore.dev>
In-Reply-To: <70492@nixpkgs.nixlore.dev>
References: <70492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70492#issuecomment-538742318
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be appropriate to have this as a generic option under `users`? Other login managers or desktop environments use faces too and often currently rely on the "special file in home for" approach. It would be nice if there was a generic option that then we could use for all of them!
