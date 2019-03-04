From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/70] Update macOS to 10.12
Date: Mon, 04 Mar 2019 01:00:33 +0000
Message-ID: <56744.c469085643@nixpkgs.nixlore.dev>
In-Reply-To: <56744@nixpkgs.nixlore.dev>
References: <56744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56744#issuecomment-469085643
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are just missing _NS* symbols you just need ```-framework CoreFoundation```
