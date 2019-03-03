From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Usability: warn about nonexistent phases
Date: Sun, 03 Mar 2019 15:34:40 +0000
Message-ID: <56785.c469034034@nixpkgs.nixlore.dev>
In-Reply-To: <56785@nixpkgs.nixlore.dev>
References: <56785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56785#issuecomment-469034034
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see.  IMO there are lots of reason to try avoiding custom builders, this being one of them.  Well, `.overrideAttrs` might do such clever warnings, though I'm not very sure about that.  You'd also need a way of disabling such a warning (another attribute?).
