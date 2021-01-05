From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X server runs as root
Date: Tue, 05 Jan 2021 06:01:20 +0000
Message-ID: <43984.c754418670@nixpkgs.nixlore.dev>
In-Reply-To: <43984@nixpkgs.nixlore.dev>
References: <43984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43984#issuecomment-754418670
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If SDDM is the only one that needs to run it as root, we should just make an exception for it and run all the others unprivilleged.
