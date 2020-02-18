From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: jailbreak Python packages by default, when doCheck = true;
Date: Tue, 18 Feb 2020 08:49:41 +0000
Message-ID: <80416.c587346706@nixpkgs.nixlore.dev>
In-Reply-To: <80416@nixpkgs.nixlore.dev>
References: <80416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80416#issuecomment-587346706
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note there is a way with pip to disable requirement checking altogether, but not on a per-package level. Also, doing this ourselves will definitely be a best effort and won't always work due to the imperative nature of `setup.py`.
