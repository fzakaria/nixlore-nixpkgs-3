From: "fiksn" <fiksn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SleepyHead: use qt5.makeDerivation and fix for Darwin
Date: Sun, 24 May 2020 19:42:47 +0000
Message-ID: <88806.c633285173@nixpkgs.nixlore.dev>
In-Reply-To: <88806@nixpkgs.nixlore.dev>
References: <88806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88806#issuecomment-633285173
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah silly me. It was caused since I experimented with `sandbox = true` in /etc/nix/nix.conf
