From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Derivation fails, seems to be location-sensitive
Date: Thu, 16 May 2019 13:41:56 +0000
Message-ID: <61357.c493072427@nixpkgs.nixlore.dev>
In-Reply-To: <61357@nixpkgs.nixlore.dev>
References: <61357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61357#issuecomment-493072427
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not location-sensitive or anything, if I clone the project and modify `CGAL/default.nix` as it was per `4.13` your project builds without any errors. So it has to be changes made in 4.14 that influence the cmake build and cause it to report those double paths. That's all the help I can give, good luck!
