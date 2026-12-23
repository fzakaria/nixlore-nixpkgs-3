From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdupes: set MANPATH for "help" command
Date: Wed, 23 Dec 2026 12:48:34 +0000
Message-ID: <606182.c7993160836@nixpkgs.nixlore.dev>
In-Reply-To: <606182@nixpkgs.nixlore.dev>
References: <606182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606182#issuecomment-7993160836
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command you'll want is `fdupes --delete .`, which launches the interactive interface. From there you should be able to type "help" to get the "fdupes-help" man page.

Let me know if that gets you there, and if not I'll put together a minimal VM repro.
