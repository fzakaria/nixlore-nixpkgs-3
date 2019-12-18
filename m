From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.dat :init at 13.13.1
Date: Wed, 18 Dec 2019 22:23:13 +0000
Message-ID: <75832.c567239642@nixpkgs.nixlore.dev>
In-Reply-To: <75832@nixpkgs.nixlore.dev>
References: <75832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75832#issuecomment-567239642
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW if you wrap your long outputs in a `` tag that will help with navigating the PR. That looks like
```markdown
<details><summary>Description goes here</summary>

markdown contents goes here

</details>
```
(the blank lines are to ensure block-level markdown inside the tag is parsed)

This renders like

Description goes here
```bash
echo "this is your contents"
```
