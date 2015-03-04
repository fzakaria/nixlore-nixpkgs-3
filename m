From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-hoodle: update to version 0.4
Date: Wed, 04 Mar 2015 11:18:45 +0000
Message-ID: <6574.c77140980@nixpkgs.nixlore.dev>
In-Reply-To: <6574@nixpkgs.nixlore.dev>
References: <6574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6574#issuecomment-77140980
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wavewave, we're getting build errors in `hoodle-extra-0.1`:

```
Preprocessing executable 'idfilepathdb' for hoodle-extra-0.1...

exe/idfilepathdb.hs:35:18:
    Could not find module ‘DiffDB’
    Use -v to see a list of the files searched for.
```
