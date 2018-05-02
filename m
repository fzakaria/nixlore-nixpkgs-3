From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreOffice Writer Spellcheck Does Not Work
Date: Wed, 02 May 2018 19:36:53 +0000
Message-ID: <33944.c386095388@nixpkgs.nixlore.dev>
In-Reply-To: <33944@nixpkgs.nixlore.dev>
References: <33944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33944#issuecomment-386095388
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved by installing a dictionary extension:
https://extensions.libreoffice.org/extensions/english-dictionaries

This isn't very apparent, and definitely takes away from the out-of-the-box experience.  Spell and grammar check are now basic expectations of a word processor, perhaps some work on packaging can simplify this process.
