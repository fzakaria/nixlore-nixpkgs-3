From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: password-store-1.7.3 fails to build on darwin
Date: Mon, 13 Jan 2020 16:36:14 +0000
Message-ID: <58975.c573753580@nixpkgs.nixlore.dev>
In-Reply-To: <58975@nixpkgs.nixlore.dev>
References: <58975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58975#issuecomment-573753580
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are failing due to this error when `pass` is executed by them:

```
gpg: can't connect to the agent: File name too long
gpg: decryption failed: No secret key
```
