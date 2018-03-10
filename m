From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add sundials
Date: Sat, 10 Mar 2018 12:44:08 +0000
Message-ID: <36526.c372027005@nixpkgs.nixlore.dev>
In-Reply-To: <36526@nixpkgs.nixlore.dev>
References: <36526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36526#issuecomment-372027005
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example also has `# since we cant expand $out in cmakeFlags` and I think I need `$out`?

https://github.com/NixOS/nixpkgs/blob/105255e6f5c6854ee9629ff1274f19711806399a/pkgs/applications/science/robotics/yarp/default.nix#L24
