From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-drawio-filter: 1.1 -> 1.2
Date: Sat, 26 Dec 2026 14:53:09 +0000
Message-ID: <607618.c8095846808@nixpkgs.nixlore.dev>
In-Reply-To: <607618@nixpkgs.nixlore.dev>
References: <607618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607618#issuecomment-8095846808
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we can take the opportunity to clean up the files for useless statements ? (e.g., get rid of the `let...in` statement)

```
{
...
python3Packages,
...
}:

python3Packages.buildPythonApplication (finalAttrs: {

...

})
```
