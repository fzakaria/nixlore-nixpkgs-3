From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] qsynth: 0.4.4 -> 0.5.0
Date: Sat, 06 Jan 2018 01:50:01 +0000
Message-ID: <32836.c355714016@nixpkgs.nixlore.dev>
In-Reply-To: <32836@nixpkgs.nixlore.dev>
References: <32836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32836#issuecomment-355714016
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default phases are like `eval "${configurePhase:-configurePhase}"`, in this case `$configurePhase` is `cmakeConfigurePhase`. You can build without cmake, or find the source that contains `src/qsynth.desktop.in`.
