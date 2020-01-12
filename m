From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-platform: 6.2.1 -> 7.0.1
Date: Sun, 12 Jan 2020 21:06:38 +0000
Message-ID: <76104.c573457239@nixpkgs.nixlore.dev>
In-Reply-To: <76104@nixpkgs.nixlore.dev>
References: <76104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76104#issuecomment-573457239
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you could always comment:
```
  badPlatforms = lib.platforms.aarch; # should be able to work, however, lack hardware necessary to ensure successful build
```

The intent of marking as bad is just to have the evaluation reflect the build results.
