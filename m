From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libmediaart: doesn't build on master
Date: Wed, 09 Jan 2019 18:55:58 +0000
Message-ID: <53701.c452814267@nixpkgs.nixlore.dev>
In-Reply-To: <53701@nixpkgs.nixlore.dev>
References: <53701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53701#issuecomment-452814267
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build log with `G_MESSAGES_DEBUG=all` set - https://gist.github.com/pbogdan/b0f7a959c7aa0c05c53ace66fa80bc71
The test suite does seem to work without sandboxing enabled but I can't figure out why that might be.
