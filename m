From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cocoapods: 1.6.2 -> 1.7.1
Date: Wed, 22 May 2019 23:38:47 +0000
Message-ID: <61906.c495013488@nixpkgs.nixlore.dev>
In-Reply-To: <61906@nixpkgs.nixlore.dev>
References: <61906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61906#issuecomment-495013488
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know cocoapods is usually targeted toward darwin, but I was able build and run pod on x86_64-linux after saying it was able to run on all platforms

```
[16:35:49] jon@jon-workstation ~/projects/nixpkgs (cocoapods)
$ ./result/bin/pod --version
1.7.0
```
