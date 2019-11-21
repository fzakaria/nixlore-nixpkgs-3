From: "rixed" <rixed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-sodium: init at 0.6.0
Date: Thu, 21 Nov 2019 19:58:15 +0000
Message-ID: <73713.c557247788@nixpkgs.nixlore.dev>
In-Reply-To: <73713@nixpkgs.nixlore.dev>
References: <73713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73713#issuecomment-557247788
X-GitHub-Login: rixed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed I had an error on macos:
```
clang-7: error: argument unused during compilation: '-fno-strict-overflow'
```

And the suggested change fixes it.
Stupid question I know, but how did you know? I couldn't see on the PR page any mention of a failed build.
