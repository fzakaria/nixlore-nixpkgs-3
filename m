From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playonlinux can't find libgobject
Date: Thu, 19 May 2016 06:16:20 +0000
Message-ID: <14914.c220236901@nixpkgs.nixlore.dev>
In-Reply-To: <14914@nixpkgs.nixlore.dev>
References: <14914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14914#issuecomment-220236901
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should be able to patch `_core.so` or else wrap the playonlinux binary with a wrapper where we set  `LD_LIBRARY_PATH`.
