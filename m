From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] cq-editor: init at 0.7.0
Date: Mon, 21 Dec 2026 18:56:19 +0000
Message-ID: <486070.c7923115823@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070#issuecomment-7923115823
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased on master and updated some packages with newer versions. It seems __structuredAttrs is now redundant on python packages, so I dropped them there.

- trame-common: 1.2.6 -> 1.3.2
- trame-client: 3.13.2 -> 4.1.5
- trame-server: 3.13.0 -> 4.2.0
- trame: 3.13.2 -> 4.0.0
- trame-vuetify: 3.2.5 -> 3.3.0
- trame-vtk: 2.11.15 -> 2.11.17
