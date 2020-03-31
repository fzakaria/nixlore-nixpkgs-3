From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whirlpool-gui: init at 0.10.1
Date: Tue, 31 Mar 2020 06:09:58 +0000
Message-ID: <83851.c606421096@nixpkgs.nixlore.dev>
In-Reply-To: <83851@nixpkgs.nixlore.dev>
References: <83851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83851#issuecomment-606421096
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

deps.nix contain quite a lot of dependencies, which results in 300k text file. I could use dynamic generation from `mkYarnPackage`, but this is not allowed in pure mode, as far as i know. What is alternative to distribute such large dependencies?
