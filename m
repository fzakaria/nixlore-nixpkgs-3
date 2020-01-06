From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium: Unable to find pkexec or kdesudo.
Date: Mon, 06 Jan 2020 11:41:52 +0000
Message-ID: <76526.c571108892@nixpkgs.nixlore.dev>
In-Reply-To: <76526@nixpkgs.nixlore.dev>
References: <76526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76526#issuecomment-571108892
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any known workarounds?

There's always `env EDITOR="code --wait" sudoedit file`
