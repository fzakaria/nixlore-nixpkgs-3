From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build pytorch
Date: Sat, 15 Sep 2018 10:53:12 +0000
Message-ID: <46032.c421552118@nixpkgs.nixlore.dev>
In-Reply-To: <46032@nixpkgs.nixlore.dev>
References: <46032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46032#issuecomment-421552118
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp you still testing this on Fedora? In your comment I think it should be:

```diff
-    pkgs_source = bootstrap.fetchFromGitHub 
+    pkgs_source = bootstrap.fetchFromGitHub {
```
