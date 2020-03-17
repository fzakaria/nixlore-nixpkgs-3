From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add python hook to enforce PEP420 namespace
Date: Tue, 17 Mar 2020 07:14:53 +0000
Message-ID: <82756.c599913605@nixpkgs.nixlore.dev>
In-Reply-To: <82756@nixpkgs.nixlore.dev>
References: <82756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82756#issuecomment-599913605
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But why do we want to force PEP 420? I am still confused by the need of removing the `__init__.py`. Was that because of `PYTHONPATH` not handling those types of namespace packages correctly?
