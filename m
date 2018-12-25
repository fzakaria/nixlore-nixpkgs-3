From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyqt5: fix sip dependency
Date: Tue, 25 Dec 2018 23:32:37 +0000
Message-ID: <52613.c449879146@nixpkgs.nixlore.dev>
In-Reply-To: <52613@nixpkgs.nixlore.dev>
References: <52613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52613#issuecomment-449879146
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `pyqt5` depends on https://pypi.org/project/PyQt5-sip/ rather than on https://pypi.org/project/SIP/.
