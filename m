From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Sun, 15 Sep 2019 21:32:14 +0000
Message-ID: <68020.c531601274@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020#issuecomment-531601274
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc: @toonn

### → https://stuff.samueldr.com/nixpkgs/manual/

 * :heavy_check_mark: That version has the togglable TOC.
 * :heavy_check_mark: That version has redirection.

To test the redirection:

 * https://stuff.samueldr.com/nixpkgs/manual/index.html#sec-emacs
 * https://stuff.samueldr.com/nixpkgs/manual/#sec-emacs

**Both** index.html and index.html-less  versions should redirect to the right location. That is because both index.html and index.html-less versions of the page are served by the nixos.org server.

I made sure to host the page at a location mimicking the URL structure from nixos.org.
