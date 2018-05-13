From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: pythonPackages.macfsevents: init at 0.8.1
Date: Sun, 13 May 2018 10:28:06 +0000
Message-ID: <36825.c388616620@nixpkgs.nixlore.dev>
In-Reply-To: <36825@nixpkgs.nixlore.dev>
References: <36825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36825#issuecomment-388616620
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
makeWrapperArgs = [ "--set DYLD_FRAMEWORK_PATH /System/Library/Frameworks" ]
```
If this applies to all Darwin packages we may as well add it to the builder.
