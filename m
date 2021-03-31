From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: editable installation mode for multiple packages
Date: Wed, 31 Mar 2021 10:14:26 +0000
Message-ID: <11957.c810950053@nixpkgs.nixlore.dev>
In-Reply-To: <11957@nixpkgs.nixlore.dev>
References: <11957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11957#issuecomment-810950053
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a discussion ongoing about standardization of editable installations across backends. One main idea is to build a tiny wheel that points to your project and install that. In our case, we could easily integrate that by adding a `editable ? false` parameter. This should also allow one to install multiple projects as editable.
https://discuss.python.org/t/standardising-editable-mode-installs-runtime-layout-not-hooks/4098/77
