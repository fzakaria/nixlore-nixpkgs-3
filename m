From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging-next: not allowed to refer to the following paths
Date: Sun, 18 Nov 2018 09:50:09 +0000
Message-ID: <50570.c439680263@nixpkgs.nixlore.dev>
In-Reply-To: <50570@nixpkgs.nixlore.dev>
References: <50570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50570#issuecomment-439680263
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like perl needs to be moved from `nativeBuildInputs` to `buildInputs`.
