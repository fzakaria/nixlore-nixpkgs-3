From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SHENZHEN I/O on Steam
Date: Tue, 13 Dec 2016 10:48:27 +0000
Message-ID: <21109.c266706921@nixpkgs.nixlore.dev>
In-Reply-To: <21109@nixpkgs.nixlore.dev>
References: <21109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21109#issuecomment-266706921
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And to answer your question -- no, we don't have any automated way to patch games ATM, and it would be difficult to do (we need to somehow track your game installations and run hooks for new ones). Also, Steam will replace this patch on the game update, and some games might check their files too, so some other solution must be found.
