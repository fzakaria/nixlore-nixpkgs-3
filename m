From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest (pytest_30 and pytest_32) fail to build on Python 3.5
Date: Wed, 13 Sep 2017 08:32:05 +0000
Message-ID: <29301.c329097279@nixpkgs.nixlore.dev>
In-Reply-To: <29301@nixpkgs.nixlore.dev>
References: <29301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29301#issuecomment-329097279
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems that the tests aren't being run at all for those

Due to a circular test dependency.

I am unable to reproduce your issue. `pytest_30` and `pytest_32` seem to build fine here with Python 3.5 on NixOS at cd286d4.
