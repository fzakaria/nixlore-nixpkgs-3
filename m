From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LaTeX cards in Anki render blank
Date: Mon, 08 Apr 2019 01:08:01 +0000
Message-ID: <59091.c480650690@nixpkgs.nixlore.dev>
In-Reply-To: <59091@nixpkgs.nixlore.dev>
References: <59091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59091#issuecomment-480650690
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't hardcode any latex path in our `anki` derivation, so you shouldn't need to do anything to it. But the `texlive` that Anki picks up from the PATH environment variable must be operational.
