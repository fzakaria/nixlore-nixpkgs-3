From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: enable code syntax highlighting
Date: Wed, 08 Mar 2017 10:27:42 +0000
Message-ID: <23627.c285004713@nixpkgs.nixlore.dev>
In-Reply-To: <23627@nixpkgs.nixlore.dev>
References: <23627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23627#issuecomment-285004713
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this isn't Markdown anymore but GitHub Flavored Markdown.

I hoped we could get syntax highlighting in the eventual manual as well by indicating the source is `markdown_github`. After fixing some small issues I got it to build, but unfortunately the syntax isn't highlighted. Checking the xml it seems a language is passed to `programlisting` so I suppose we need to fix the stylesheet.
