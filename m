From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add package: scim
Date: Tue, 03 Mar 2015 03:09:52 +0000
Message-ID: <6615.c76879038@nixpkgs.nixlore.dev>
In-Reply-To: <6615@nixpkgs.nixlore.dev>
References: <6615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6615#issuecomment-76879038
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's almost same as `vim` license: http://vimdoc.sourceforge.net/htmldoc/uganda.html.

How about use:

```
license = {
  fullName = "SCIM License";
  url = "https://github.com/andmarti1424/scim/raw/master/LICENSE";
};
```
