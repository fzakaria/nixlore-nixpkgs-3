From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtkWithQt4: remove package
Date: Sat, 21 Mar 2020 22:42:08 +0000
Message-ID: <83025.c602114878@nixpkgs.nixlore.dev>
In-Reply-To: <83025@nixpkgs.nixlore.dev>
References: <83025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83025#issuecomment-602114878
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need vtk with qt5 support, you could implement it (you will need to test that it is working). Otherwise, we could say "if it is not built on Hydra, it doesn't exist".
