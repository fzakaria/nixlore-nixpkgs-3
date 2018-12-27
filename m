From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sip: make sip-module name overridable
Date: Thu, 27 Dec 2018 14:52:21 +0000
Message-ID: <52956.c450164542@nixpkgs.nixlore.dev>
In-Reply-To: <52956@nixpkgs.nixlore.dev>
References: <52956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52956#issuecomment-450164542
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yet the sip tool and the pyqt5 sip module may be separated further: #52968.
This would prevent a file conflict in the user environment if the user somehow installs multiple sips.
