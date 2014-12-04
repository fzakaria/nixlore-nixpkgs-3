From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Tox: Update libtoxcore, qtox, utox and toxic
Date: Thu, 04 Dec 2014 09:31:57 +0000
Message-ID: <5217.c65565636@nixpkgs.nixlore.dev>
In-Reply-To: <5217@nixpkgs.nixlore.dev>
References: <5217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5217#issuecomment-65565636
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The travis failure seems legit here:

```
../src/toxprpl.c:833:5: error: too many arguments to function 'tox_bootstrap_from_address'
```

Seems like some of the applications didn't update to the new libtox api.
