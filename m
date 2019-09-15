From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Sun, 15 Sep 2019 00:17:11 +0000
Message-ID: <68020.c531523560@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020#issuecomment-531523560
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Answering @toonn's question:

> But when you go narrower you lose the index completely?

Not at all! There are three ways the narrow view allows the user to navigate:

  * The navigation icons at the top, to move to siblings or parent nodes.
  * The local TOC gets expanded at the top of the content, for easy visualization of the parent nodes, and the document's nodes.
  * The full TOC is present at the end of the document.

In fact, the narrow view shows more to the user, compared to the full view. Though, in reality the additional navigation at the end of the page is not as trivial to use.

> The nice thing about the python docs is that you can choose whether you want the index visible or not and that it's never inaccessible.

And you're right, it's nice to have the option to toggle it :).
