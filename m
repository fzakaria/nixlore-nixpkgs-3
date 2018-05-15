From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uim: 1.8.6 -> 1.8.6-20180501-git, switch to fetchFromGitHub
Date: Tue, 15 May 2018 03:40:33 +0000
Message-ID: <40415.c389033097@nixpkgs.nixlore.dev>
In-Reply-To: <40415@nixpkgs.nixlore.dev>
References: <40415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40415#issuecomment-389033097
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij The easiest thing to do is  
```
meta.broken = stdenv.hostPlatform.isAarch64;
```
And anyways, there's no good reason it *shouldn't* work on that platform, right :)
