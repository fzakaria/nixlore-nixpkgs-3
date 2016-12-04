From: "PyroLagus" <PyroLagus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Review security of nixpkgs commit process
Date: Sun, 04 Dec 2016 04:58:41 +0000
Message-ID: <20836.c264684608@nixpkgs.nixlore.dev>
In-Reply-To: <20836@nixpkgs.nixlore.dev>
References: <20836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-264684608
X-GitHub-Login: PyroLagus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having an option for nix to store the old nix expressions of installed packages and displaying a diff between the previous version and the new one before upgrading a package. And of course display the whole expression when installing a new package. This is how some AUR helpers work, and I think it would help in detecting whether a package was tampered with. Most updates will just involve changing the version variable and the hashes, so it wouldn't even be unrealistic to check all of the diffs before an upgrade.
