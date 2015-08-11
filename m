From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] if users.mutableUsers is false, require root password to be set
Date: Tue, 11 Aug 2015 19:16:31 +0000
Message-ID: <5329.c130025899@nixpkgs.nixlore.dev>
In-Reply-To: <5329@nixpkgs.nixlore.dev>
References: <5329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5329#issuecomment-130025899
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would a separate "mutable-password" option (+an assert with a descriptive explanation of the problem) be enough? So one has to either set a password through config for root/user in wheel, or declare that a password is set outside of it?
