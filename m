From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Thu, 11 Jan 2018 09:03:58 +0000
Message-ID: <33673.c356869982@nixpkgs.nixlore.dev>
In-Reply-To: <33673@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#issuecomment-356869982
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the logic of creating a `jupyter notebook` with a set of kernels can be factored out of the module and into a function in Nixpkgs.
