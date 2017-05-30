From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: impossible constraints of pythonPackages.trezor_agent and electrum
Date: Tue, 30 May 2017 17:23:57 +0000
Message-ID: <26249.c304949205@nixpkgs.nixlore.dev>
In-Reply-To: <26249@nixpkgs.nixlore.dev>
References: <26249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26249#issuecomment-304949205
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

9/10 times these specific versions are not required and are simply due to the developers using something like pip freeze (damn the person implementing that!).
I suggest you patch keepkey to remove the pinning to the specific version.
