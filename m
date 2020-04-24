From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Haskell package set to LTS 15.9 (plus other fixes)
Date: Fri, 24 Apr 2020 15:36:57 +0000
Message-ID: <85926.c619085808@nixpkgs.nixlore.dev>
In-Reply-To: <85926@nixpkgs.nixlore.dev>
References: <85926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85926#issuecomment-619085808
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As we expected last week, `brittany` is broken: https://github.com/NixOS/nixpkgs/issues/85923

We may want to look into it because the error message there is odd, haven't seen that before:
```
Setup: Encountered missing or private dependencies:
base <0 && <999
```
