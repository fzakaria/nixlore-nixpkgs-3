From: "SuzanneSoy" <SuzanneSoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build working standalone executables using racket
Date: Mon, 25 Jan 2016 10:06:40 +0000
Message-ID: <11698.c174458513@nixpkgs.nixlore.dev>
In-Reply-To: <11698@nixpkgs.nixlore.dev>
References: <11698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11698#issuecomment-174458513
X-GitHub-Login: SuzanneSoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm this bug. Worth noting: I get issues from racket's packaging system when running the following command, which might be related (not sure, I didn't investigate):

```
raco pkg install --deps search-auto --update-deps --skip-installed alexis-util cover cover-coveralls debug
```
