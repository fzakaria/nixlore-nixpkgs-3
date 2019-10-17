From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python.pkgs.tensorflow: 1.14.0 -> 1.15.0
Date: Thu, 17 Oct 2019 20:00:43 +0000
Message-ID: <71282.c543337998@nixpkgs.nixlore.dev>
In-Reply-To: <71282@nixpkgs.nixlore.dev>
References: <71282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71282#issuecomment-543337998
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the build still doesn't quite work with bazel 1.0. Upstream is tracking this here: https://github.com/tensorflow/tensorflow/pull/33240
