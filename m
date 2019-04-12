From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpl: init at 2.3
Date: Fri, 12 Apr 2019 21:25:08 +0000
Message-ID: <59281.c482728114@nixpkgs.nixlore.dev>
In-Reply-To: <59281@nixpkgs.nixlore.dev>
References: <59281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59281#issuecomment-482728114
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the netlib docs `mpirun` is required to get this working. As this is documented upstream, I guess that it's fine to distribute `openmpi` and `hpl` as two packages as done upstream.

Built and tested locally :+1:
