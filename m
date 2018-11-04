From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnu-crypt.h missing, causes `pip install bcrypt==1.0.2` to fail
Date: Sun, 04 Nov 2018 07:40:10 +0000
Message-ID: <49724.c435649042@nixpkgs.nixlore.dev>
In-Reply-To: <49724@nixpkgs.nixlore.dev>
References: <49724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49724#issuecomment-435649042
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `pip` is not supported. You already provide a Python environment that includes `bcrypt`, so why run `pip` again?
