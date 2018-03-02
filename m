From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Py junos eznc
Date: Fri, 02 Mar 2018 20:05:55 +0000
Message-ID: <36215.r100896156@nixpkgs.nixlore.dev>
In-Reply-To: <36215@nixpkgs.nixlore.dev>
References: <36215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36215#pullrequestreview-100896156
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please ensure that tests are run for each package, if it provides some. You may have to set `checkInputs` and `checkPhase`.
If there are no tests, add the following lines:
```
# no tests implemented
doCheck = false;
```
