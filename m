From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] khal: 0.7.0 -> 0.8.2
Date: Wed, 25 May 2016 17:40:37 +0000
Message-ID: <15625.c221650743@nixpkgs.nixlore.dev>
In-Reply-To: <15625@nixpkgs.nixlore.dev>
References: <15625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15625#issuecomment-221650743
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this package needs pytest as testrunner. Add it to `buildInputs` and add

```
checkPhase = ''
  py.test
''

```
