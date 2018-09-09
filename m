From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Sun, 09 Sep 2018 03:56:02 +0000
Message-ID: <45960.c419689024@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-419689024
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New report!

 * https://gist.github.com/samueldr/caa598cd7c6978a7cfb33ed3b525e01e

With more data!! Builds with dependency failures now present the dependencies that failed in their cell. You can easily gauge how much trouble a single package can fix. E.g. you can see the multiple perl `Module-Build-XSUtil` failures (per perl version) cause 103 failures on Darwin! I'm thinking as the next improvement that I should index those somehow so we can have a direct list of big hitting fixes.
