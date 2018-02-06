From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] security.acme: added reload and restart lists for sytemd targets
Date: Tue, 06 Feb 2018 21:23:51 +0000
Message-ID: <34388.r94509650@nixpkgs.nixlore.dev>
In-Reply-To: <34388@nixpkgs.nixlore.dev>
References: <34388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34388#pullrequestreview-94509650
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the build of the manual:
```
options-db.xml:6594: parser error : Opening and ending tag mismatch: name line 6594 and option
(<option>security.acme.cert.<name>.group</option>) to read SSL private certifica
```
