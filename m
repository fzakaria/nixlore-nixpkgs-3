From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: add option to enable pinentry-emacs
Date: Sun, 18 Feb 2018 19:57:43 +0000
Message-ID: <34982.c366542700@nixpkgs.nixlore.dev>
In-Reply-To: <34982@nixpkgs.nixlore.dev>
References: <34982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34982#issuecomment-366542700
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I can make the flag just a check for the emacs package. For non-NixOS, though, this will make it difficult to enable while using an externally-installed emacs. Is there precedent here?
