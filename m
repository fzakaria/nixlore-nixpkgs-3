From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql parallel builds fail on Darwin
Date: Tue, 27 Nov 2018 20:30:17 +0000
Message-ID: <51093.c442205927@nixpkgs.nixlore.dev>
In-Reply-To: <51093@nixpkgs.nixlore.dev>
References: <51093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51093#issuecomment-442205927
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we know if that failure in the IRC logs you linked was on Darwin? We could disable parallel building on Darwin, but if this affects Linux too we'd be better doing both.
