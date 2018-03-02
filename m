From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix default.nix is garbage collected
Date: Fri, 02 Mar 2018 14:09:53 +0000
Message-ID: <36190.c369930341@nixpkgs.nixlore.dev>
In-Reply-To: <36190@nixpkgs.nixlore.dev>
References: <36190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36190#issuecomment-369930341
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether I understand this correctly. You want to prevent the garbage collector from collecting a file that it *could* collect so that this file doesn't have to be re-built even though it *can* be re-built?
