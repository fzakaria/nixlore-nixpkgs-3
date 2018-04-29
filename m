From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS docs: making it easier to hack on
Date: Sun, 29 Apr 2018 21:44:48 +0000
Message-ID: <39649.c385284379@nixpkgs.nixlore.dev>
In-Reply-To: <39649@nixpkgs.nixlore.dev>
References: <39649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39649#issuecomment-385284379
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can the pre-build docs be autoformatted - something like gofmt or prettier? Not sure how much whitespace matters with XML but it can affect people's editing experirence. 

Last time I edited the docs, I found myself adding linebreaks and such manually - maybe I didn't need to worry about that? Sorry if this seems off-topic, but it quickly turned me off docs editing since I mostly write autoformatted code these days. Formatter would have to be a library and ideally run in CI to avoid messy diffs.

Quick search pulled up:
* https://unix.stackexchange.com/a/62465 
* https://github.com/DotJoshJohnson/vscode-xml/issues/5#issuecomment-169460099 
* https://github.com/FabianLauer/vs-code-xml-format (powered by https://github.com/FabianLauer/tsxml/)
