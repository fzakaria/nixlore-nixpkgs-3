From: "akaWolf" <akaWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: qtcreator: fix examples (make them visible)
Date: Mon, 28 Sep 2015 08:43:51 +0000
Message-ID: <9817.c143680023@nixpkgs.nixlore.dev>
In-Reply-To: <9817@nixpkgs.nixlore.dev>
References: <9817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9817#issuecomment-143680023
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor 
There is qt54.doc package. I think, if you add it to Qt Creator build inputs, QtC should find documentation. Why did you create buildDocs parameter and «qt5-with-docs» package?
Examples should be build and installed with Qt Base submodule.
So «qt5-with-examples» without buildDocs parameter would be more logical, I think.
