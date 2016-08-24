From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-htmlize: fix url -- see http://fly.srk.fer.hr/
Date: Wed, 24 Aug 2016 10:29:41 +0000
Message-ID: <17955.c242020840@nixpkgs.nixlore.dev>
In-Reply-To: <17955@nixpkgs.nixlore.dev>
References: <17955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17955#issuecomment-242020840
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

melpa itself has chosen to draw from somewhere else, so this seems like a poor choice.  From [the updated recipe](https://github.com/melpa/melpa/blob/master/recipes/htmlize):

```
(htmlize
 :repo "dunn/htmlize-mirror"
:fetcher github)
```
