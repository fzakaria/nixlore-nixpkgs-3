From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtcreator: refactor for using qt54; qt4SDK, qt5SDK: commented
Date: Wed, 26 Aug 2015 16:38:08 +0000
Message-ID: <9343.c135099940@nixpkgs.nixlore.dev>
In-Reply-To: <9343@nixpkgs.nixlore.dev>
References: <9343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9343#issuecomment-135099940
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akaWolf If you think we should build with dependencies other than those listed in `qt.pro`, please open a separate issue/PR for that. Our Qt Tools are built with Qt Webkit, so the environment variable settings are correct.
