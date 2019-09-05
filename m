From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20190701_a -> 20190901_a
Date: Thu, 05 Sep 2019 19:50:40 +0000
Message-ID: <65726.c528551895@nixpkgs.nixlore.dev>
In-Reply-To: <65726@nixpkgs.nixlore.dev>
References: <65726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65726#issuecomment-528551895
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg build on Linux fails because of an internal compiler error:
```
gfortran: internal compiler error: Killed (program f951)
Please submit a full bug report,
with preprocessed source if appropriate.
See <https://gcc.gnu.org/bugs/> for instructions.
```
I'm not sure why this fails on OfBorg but not on both local installations of NixOs Debian?
