From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: Sign In with SSO hangs on "Connecting..."
Date: Mon, 16 Dec 2019 11:47:36 +0000
Message-ID: <73532.c566028236@nixpkgs.nixlore.dev>
In-Reply-To: <73532@nixpkgs.nixlore.dev>
References: <73532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73532#issuecomment-566028236
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Qt has a stable ABI, any binary linked against a 5.x release is compatible with newer 5.x releases, re-linking Zoom against 5.12 is fine.
