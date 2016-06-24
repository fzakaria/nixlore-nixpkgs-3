From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcplay: init at 2.0
Date: Fri, 24 Jun 2016 11:04:35 +0000
Message-ID: <16471.c228318065@nixpkgs.nixlore.dev>
In-Reply-To: <16471@nixpkgs.nixlore.dev>
References: <16471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16471#issuecomment-228318065
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will not work since you also have to change the import from `fetchurl` to `fetchFromGitHub` :)
