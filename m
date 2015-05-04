From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS manual on one page, please
Date: Mon, 04 May 2015 14:27:12 +0000
Message-ID: <7607.c98726426@nixpkgs.nixlore.dev>
In-Reply-To: <7607@nixpkgs.nixlore.dev>
References: <7607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7607#issuecomment-98726426
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman I agree. From a pure usability point of view, and bearing in mind that the primary reason anyone will open the manual is to search for something, single-page is superior for the manual sans options. But again, I haven't heard a reason why we can't give the user the choice between both, even if it means that we won't have an in-built search function done in sphinx/js/whatever for the multi-page version.

My rationale so far for giving the user a choice:
1. Give users a single-page manual without the options (which is separated out anyway), so they can easily search for stuff using their viewer of choice and its respective search function.
2. Give users a multi-page manual for casual reading and studying. This would make it behave much more like the type of document one might want to read when wanting to learn something, similar to a book.

A simple landing page with a choice for either option presented to the user maybe?
