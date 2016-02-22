From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Documentation: rewrite Python docs
Date: Mon, 22 Feb 2016 18:47:25 +0000
Message-ID: <13320.c187314504@nixpkgs.nixlore.dev>
In-Reply-To: <13320@nixpkgs.nixlore.dev>
References: <13320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13320#issuecomment-187314504
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updated this PR. Unfortunately I get the following errors:

```
manual.xml:7: element para: Relax-NG validity error : Did not expect element para there
manual.xml:3: element section: Relax-NG validity error : Did not expect element section there
manual.xml:3: element section: Relax-NG validity error : Element chapter has extra content: section
manual.xml:4: element info: Relax-NG validity error : Element book has extra content: info
manual.xml fails to validate
```
