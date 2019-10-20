From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrayfire: do not use cudatoolkit at all on darwin
Date: Sun, 20 Oct 2019 16:59:36 +0000
Message-ID: <71454.c544270715@nixpkgs.nixlore.dev>
In-Reply-To: <71454@nixpkgs.nixlore.dev>
References: <71454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71454#issuecomment-544270715
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is an extension to #71413. In order to build properly on MacOS, cudatoolkit needs to be left out of the picture.
