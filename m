From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot import opencv python module
Date: Sat, 06 Jul 2019 15:52:57 +0000
Message-ID: <64363.c508936041@nixpkgs.nixlore.dev>
In-Reply-To: <64363@nixpkgs.nixlore.dev>
References: <64363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64363#issuecomment-508936041
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should attempting to install this package as a python37Package throw an error? Or is the current behavior as expected? What is normative in this case?

No, we should disable it then in case of Python 3.
