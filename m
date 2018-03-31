From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frescobaldi: 2.0.16 -> 3.0.0; fix build
Date: Sat, 31 Mar 2018 08:38:17 +0000
Message-ID: <38028.c377677087@nixpkgs.nixlore.dev>
In-Reply-To: <38028@nixpkgs.nixlore.dev>
References: <38028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38028#issuecomment-377677087
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I'm sorry if I'm misunderstanding your example, but what would be wrong with the following expression:

```
frescobaldi.override { poppler-qt5 = poppler-qt-override; }
```

I patched `fetchFromGitHub` in the example above which was part of the attribute set used to build `frescobaldi`. What I currently don't understand is why we just can't modify all other values of this attribute set, but as I said, I might be missing something %)
