From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of bundled dependencies in libreoffice
Date: Mon, 14 Sep 2015 10:47:08 +0000
Message-ID: <9841.c140035585@nixpkgs.nixlore.dev>
In-Reply-To: <9841@nixpkgs.nixlore.dev>
References: <9841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9841#issuecomment-140035585
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this kind of change is likely to make the libreoffice closure _larger_ because you get all the unnecessary stuff from the dependencies (like header files).
