From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtensorflow: 1.9.0 -> 1.10.1
Date: Thu, 20 Sep 2018 21:37:41 +0000
Message-ID: <47025.c423342059@nixpkgs.nixlore.dev>
In-Reply-To: <47025@nixpkgs.nixlore.dev>
References: <47025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47025#issuecomment-423342059
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2 weeks ago I [reverted](https://github.com/NixOS/nixpkgs/commit/6e14b9fc2d738b18948d221367899c16db92f622#diff-553dae07c84ebb8f571b52cfa2b5a540) the  libtensorflow: 1.9.0 -> 1.10 upgrade because it breaks the tensorflow Haskell package which at the moment is the only user of libtensorflow. Lets wait with this upgrade until the Haskell package supports it.
