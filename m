From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.{pygobject3,gst-python} collision on 17.09
Date: Tue, 16 Jan 2018 14:14:38 +0000
Message-ID: <33932.c357972697@nixpkgs.nixlore.dev>
In-Reply-To: <33932@nixpkgs.nixlore.dev>
References: <33932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33932#issuecomment-357972697
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also `python.withPackages (pkgs: with pkgs; [ gst-python pygobject3 ])` is usually used.
