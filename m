From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compile kernel with retpoline GCC support
Date: Mon, 29 Jan 2018 19:20:45 +0000
Message-ID: <34383.c361355871@nixpkgs.nixlore.dev>
In-Reply-To: <34383@nixpkgs.nixlore.dev>
References: <34383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34383#issuecomment-361355871
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All right, fair enough.

I'm not going to argue it. If I were, however, than a counterargument might look like this: There is likely to be mitigations application-side as well as kernel-side, and having a single flag to disable all of them would be useful. On the flip side, I'm having trouble thinking of a single decent reason for doing so in e.g. Chrome.
