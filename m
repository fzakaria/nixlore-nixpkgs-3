From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Darwin support for Swift
Date: Tue, 06 Sep 2022 09:50:13 +0000
Message-ID: <37473.c1237924506@nixpkgs.nixlore.dev>
In-Reply-To: <37473@nixpkgs.nixlore.dev>
References: <37473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37473#issuecomment-1237924506
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the lack of updates, but there is now a PR: https://github.com/NixOS/nixpkgs/pull/189977

I was able to get the Swift compiler itself working on Darwin shortly after the last update, but then spent a lot of time tweaking installation details and issues with SwiftPM. There is a lot of Darwin-specific logic in the whole toolchain.

So status is that we're able to build basic (CLI) stuff on all platforms using SwiftPM, but I've not yet got it to build a simple SwiftUI app.
