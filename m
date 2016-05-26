From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: ensure TERMINFO is set before user shells are run
Date: Thu, 26 May 2016 01:00:28 +0000
Message-ID: <15384.c221750801@nixpkgs.nixlore.dev>
In-Reply-To: <15384@nixpkgs.nixlore.dev>
References: <15384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15384#issuecomment-221750801
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the other shells already handle late terminfo/dirs changes and fish is patched to do the same, then that definitely be preferred.
