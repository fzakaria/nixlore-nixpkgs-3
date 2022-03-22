From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drone-server: init
Date: Tue, 22 Mar 2022 20:28:20 +0000
Message-ID: <73971.c1075606747@nixpkgs.nixlore.dev>
In-Reply-To: <73971@nixpkgs.nixlore.dev>
References: <73971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73971#issuecomment-1075606747
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: Drone is not fully open source anymore. There is a community fork of the last open version. https://woodpecker-ci.org/
We use it at https://codeberg.org/ and it works well. So i suggest to package that instead.
