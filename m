From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add darwin support
Date: Mon, 28 May 2018 05:16:53 +0000
Message-ID: <40990.c392421415@nixpkgs.nixlore.dev>
In-Reply-To: <40990@nixpkgs.nixlore.dev>
References: <40990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40990#issuecomment-392421415
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry was away for the weekend, I looked into this more and found this:

https://stackoverflow.com/questions/9988125/shebang-pointing-to-script-also-having-shebang-is-effectively-ignored
https://en.wikipedia.org/wiki/Shebang_(Unix)

> In Darwin under MacOS X, the file specified by interpreter must be an executable binary, and cannot be a script.
