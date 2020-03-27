From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python38Packages.scikit-build: tests fail on python 3.8
Date: Fri, 27 Mar 2020 20:22:09 +0000
Message-ID: <83305.c605298504@nixpkgs.nixlore.dev>
In-Reply-To: <83305@nixpkgs.nixlore.dev>
References: <83305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83305#issuecomment-605298504
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like failures are related to python3.8 deprecation of ``platform.linux_distribution()``. https://github.com/scikit-build/scikit-build/pull/458
PR Incoming.
