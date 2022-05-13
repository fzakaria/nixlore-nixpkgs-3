From: "coderfromhere" <coderfromhere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a libpq package
Date: Fri, 13 May 2022 17:35:14 +0000
Message-ID: <61580.c1126286729@nixpkgs.nixlore.dev>
In-Reply-To: <61580@nixpkgs.nixlore.dev>
References: <61580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-1126286729
X-GitHub-Login: coderfromhere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `postgresql.lib` include `psql` bin util at the moment? In most dev environments I worked with, `libpq` almost always assumed `psql` for debuggin purposes. But overall I'd like to see client utilities be separate from the server and lib derivation.
