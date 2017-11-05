From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.xserver: fix defaults of X11
Date: Sun, 05 Nov 2017 11:42:41 +0000
Message-ID: <31268.c341966892@nixpkgs.nixlore.dev>
In-Reply-To: <31268@nixpkgs.nixlore.dev>
References: <31268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31268#issuecomment-341966892
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee, @NeQuissimus, @vyp , would that work for your use cases?
Basically this changes select the first activated window / desktop manager as the default one if any is set, and if the default is still "none".

Is there a use case for having a system wide window / desktop manager while not having any enabled by default?
