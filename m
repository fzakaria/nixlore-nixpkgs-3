From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QGIS: 2.18.17 -> 3.0.1 plus required libs
Date: Fri, 30 Mar 2018 02:07:55 +0000
Message-ID: <38022.c377425204@nixpkgs.nixlore.dev>
In-Reply-To: <38022@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022#issuecomment-377425204
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I re-added QGIS 2.18 as well as resolved the noted issues. Other changes with latest commits:

* Qscintilla is 2.9 not 2.10 as in the original commits. 2.10 has a different library naming convention (`_qtN` suffix) which would change the interface for any existing qscintilla dependents. I don't know if that would matter so I'll defer the upgrade till later. 
* partitioned the python package changes into separate commits.
