From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.face_recognition: init at 1.2.1
Date: Thu, 22 Mar 2018 08:49:21 +0000
Message-ID: <37566.c375221410@nixpkgs.nixlore.dev>
In-Reply-To: <37566@nixpkgs.nixlore.dev>
References: <37566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37566#issuecomment-375221410
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this shortly and encountered
```
UnicodeEncodeError: 'ascii' codec can't encode character u'\xe4' in position 21: ordinal not in range(128)
```
when using Python 2. There was no problem with Python 3. Did you test both versions?
