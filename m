From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: init at 9.11.0
Date: Mon, 12 Sep 2016 12:15:02 +0000
Message-ID: <18507.c246329168@nixpkgs.nixlore.dev>
In-Reply-To: <18507@nixpkgs.nixlore.dev>
References: <18507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18507#issuecomment-246329168
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can fix the darwin build by adding `"CXX=c++"` to the `configureFlags` (and removing `gcc` from the `buildInputs`).
