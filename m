From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.awkward1: init at 0.1.28
Date: Mon, 11 Nov 2019 11:09:33 +0000
Message-ID: <73212.c552399480@nixpkgs.nixlore.dev>
In-Reply-To: <73212@nixpkgs.nixlore.dev>
References: <73212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73212#issuecomment-552399480
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build python27Packages.awkward_1 python37Packages.awkward_1 python38Packages.awkward_1

@FRidh There won't be a collision, the new package provides only "import awkward1", the old one will provide "import awkward" and soon "import awkward0".
