From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build Intellij IDEA
Date: Tue, 08 Nov 2016 13:34:24 +0000
Message-ID: <20248.c259137217@nixpkgs.nixlore.dev>
In-Reply-To: <20248@nixpkgs.nixlore.dev>
References: <20248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20248#issuecomment-259137217
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The attribute is called `idea.idea-community`:

```
$ nix-shell -p idea.idea-community
```
