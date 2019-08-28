From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby: 2.5.3 -> 2.6.3, rubygems 3.0.3 -> 3.0.6
Date: Wed, 28 Aug 2019 07:32:32 +0000
Message-ID: <67597.c525621082@nixpkgs.nixlore.dev>
In-Reply-To: <67597@nixpkgs.nixlore.dev>
References: <67597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67597#issuecomment-525621082
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tho following packages can not be built:

airwave futhark inav libsForQt511.khotkeys libtensorflow python27Packages.baselines python27Packages.dm-sonnet python27Packages.edward python27Packages.graph_nets python27Packages.tensorflow python27Packages.tensorflow-probability python27Packages.tensorflowWithCuda python27Packages.tflearn python37Packages.optuna python37Packages.tensorflowWithCuda qgis qgis-unwrapped qmc2 quodlibet quodlibet-full quodlibet-without-gst-plugins quodlibet-xine quodlibet-xine-full sleepyhead

All of those fail on unstable too, so we should be good to go :+1:
