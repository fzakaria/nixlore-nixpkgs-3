From: "flyfloh" <flyfloh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pymetno: init at 0.5.0
Date: Fri, 28 Feb 2020 22:11:01 +0000
Message-ID: <78132.c592752277@nixpkgs.nixlore.dev>
In-Reply-To: <78132@nixpkgs.nixlore.dev>
References: <78132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78132#issuecomment-592752277
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would be okay with doing `pythonImportsCheck` on the majority of importable modules.

I don't quite get that. What does `pythonImportsCheck` do? `grep`ing for it didn't really enlighten me. Seems like most packages that use it put themselves in there.

Should I do something like this?

```
pythonImportsCheck = [ "pymetno"];
```
