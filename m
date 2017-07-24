From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.gdal broken on x86_64-darwin
Date: Mon, 24 Jul 2017 18:29:05 +0000
Message-ID: <18194.c317513035@nixpkgs.nixlore.dev>
In-Reply-To: <18194@nixpkgs.nixlore.dev>
References: <18194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18194#issuecomment-317513035
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp What do you mean by "settings"? Here's some build info:
 * OSX: 10.11.6
 * nix: 1.11.13
 * nixpkgs: 17.09pre111304.5328102325
 * `clang --version`
```
Apple LLVM version 8.0.0 (clang-800.0.42.1)
Target: x86_64-apple-darwin15.6.0
Thread model: posix
InstalledDir: /Library/Developer/CommandLineTools/usr/bin```
```

And a huge build log: https://gist.github.com/siddharthist/74ccfb272ba32d0122f8ebb7139bf759

Thanks for your quick response and willingness to take a look at this!
