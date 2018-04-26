From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine does not build on darwin
Date: Thu, 26 Apr 2018 12:42:24 +0000
Message-ID: <36932.c384627061@nixpkgs.nixlore.dev>
In-Reply-To: <36932@nixpkgs.nixlore.dev>
References: <36932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36932#issuecomment-384627061
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error appears to be:

```
Could not resolve SDK product version for 'macosx'. 
Building Qt WebEngine requires a macOS SDK version of 10.11 or newer. Current version is .
QtWebEngine will not be built.
```
