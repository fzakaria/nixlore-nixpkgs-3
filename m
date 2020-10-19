From: "kennyballou" <kennyballou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: Sign In with SSO hangs on "Connecting..."
Date: Mon, 19 Oct 2020 16:52:19 +0000
Message-ID: <73532.c712296403@nixpkgs.nixlore.dev>
In-Reply-To: <73532@nixpkgs.nixlore.dev>
References: <73532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73532#issuecomment-712296403
X-GitHub-Login: kennyballou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still having this issue with the zoom-us version 5.3.469451.0927 and the work around using `xdg-open` is not working either.

In the latter case, I receive the following error after my token address: "The specified location is not supported".

I have not tried creating a custom override for `zoom`, but I may try that later.
