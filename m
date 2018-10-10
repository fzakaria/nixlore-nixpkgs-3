From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskellPackages] pandoc-crossref updated to v0.3.3.0, when it shouldn't be
Date: Wed, 10 Oct 2018 11:03:34 +0000
Message-ID: <47872.c428530935@nixpkgs.nixlore.dev>
In-Reply-To: <47872@nixpkgs.nixlore.dev>
References: <47872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47872#issuecomment-428530935
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you check version constraints at all when bumping packages in `haskellPackages` by the way? Because if you do, this issue would indicate that something went terribly wrong there. And if you don't... just why?
