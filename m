From: "giogadi" <giogadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub sha256 checksum error
Date: Wed, 11 Mar 2015 13:19:22 +0000
Message-ID: <6750.c78260834@nixpkgs.nixlore.dev>
In-Reply-To: <6750@nixpkgs.nixlore.dev>
References: <6750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6750#issuecomment-78260834
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fixes it! Can this perhaps be done in a more user-friendly way, or at least document this behavior at the definition of the fetchFromGitHub function?
