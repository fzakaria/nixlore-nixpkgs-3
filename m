From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Wed, 11 Dec 2019 17:27:12 +0000
Message-ID: <70910.c564649050@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-564649050
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tf 2.1.0 is in the [rc phase](https://github.com/tensorflow/tensorflow/releases). I propose that we skip 2.0.0 (since it has little benefit over 1.15.0) for now, but update to 2.1.0 as soon as it is available.
