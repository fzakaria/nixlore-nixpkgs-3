From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override the default compiler
Date: Wed, 31 Oct 2018 18:46:33 +0000
Message-ID: <38552.c434803776@nixpkgs.nixlore.dev>
In-Reply-To: <38552@nixpkgs.nixlore.dev>
References: <38552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38552#issuecomment-434803776
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But, we really need something a little less strict like ```ignoreRequisites``` or something. Lots of packages hardcode CC for debugging.
