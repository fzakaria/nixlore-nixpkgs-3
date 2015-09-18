From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-unfree: Cannot build with kernel 4.{2, 3}
Date: Fri, 18 Sep 2015 16:01:14 +0000
Message-ID: <9903.c141493473@nixpkgs.nixlore.dev>
In-Reply-To: <9903@nixpkgs.nixlore.dev>
References: <9903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9903#issuecomment-141493473
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, AMD released Catalyst 15.9 the other day, but 4.x kernels still aren't officially supported. I take this as a signal that they probably never will be until after the `fglrx` -> `amdgpu` migration. I'm not aware of any community patches available yet for 4.2. I can take a crack at doing the work myself, but it'll probably be at least a week before I have the time.
