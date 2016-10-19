From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper doesn't process @option files
Date: Wed, 19 Oct 2016 13:07:28 +0000
Message-ID: <19680.c254806852@nixpkgs.nixlore.dev>
In-Reply-To: <19680@nixpkgs.nixlore.dev>
References: <19680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19680#issuecomment-254806852
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's an interesting exchange. It seems though, that guix' approach doesn't deal with `@response` files either. There doesn't seem to be a way around unpacking them in the wrapper ...
