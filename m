From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: http-parser: build fails on Darwin
Date: Thu, 25 Oct 2018 07:03:31 +0000
Message-ID: <48804.c432937877@nixpkgs.nixlore.dev>
In-Reply-To: <48804@nixpkgs.nixlore.dev>
References: <48804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48804#issuecomment-432937877
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build of http-parser also fails on my machine with macOS Mojave (Xcode 10.0). Building using `xcbuild` solves the problem. Shall I do a pull request?
