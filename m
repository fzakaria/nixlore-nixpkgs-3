From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incompatible services.phpfpm change
Date: Tue, 26 Jul 2016 07:11:37 +0000
Message-ID: <17253.c235181484@nixpkgs.nixlore.dev>
In-Reply-To: <17253@nixpkgs.nixlore.dev>
References: <17253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17253#issuecomment-235181484
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should introduce a `mkChangedOptionModule` for such cases that would print something like:

```
The option definition X.Y.Z in FILE has been changed to a A.B.C that has a different option type. Update the configuration accordingly to A.B.C documentation.
```
