From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtkWithQt4: remove package
Date: Sat, 21 Mar 2020 22:23:04 +0000
Message-ID: <83025.c602113127@nixpkgs.nixlore.dev>
In-Reply-To: <83025@nixpkgs.nixlore.dev>
References: <83025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83025#issuecomment-602113127
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package builds fine with `qt5.qtbase`, so I could change the name and Qt version instead of removing?  Or remove the package but leave these parameters to allow custom realizations?
