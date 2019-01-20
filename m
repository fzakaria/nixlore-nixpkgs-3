From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative cups configuration
Date: Sun, 20 Jan 2019 17:11:38 +0000
Message-ID: <52776.c455884037@nixpkgs.nixlore.dev>
In-Reply-To: <52776@nixpkgs.nixlore.dev>
References: <52776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52776#issuecomment-455884037
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually ran into problems with the imperative configuration. I configured my printer (samsung scx3200) and after a system upgrade i was unable to print anymore. An error was shown in the cups web interface for the printer: "unable to load PPD, /nix/store/.... no such file or directory". It looks like the driver i used was garbage-collected.
That would not happen with a declarative configuration. However i am certain that this module is no easy piece of work because it requires deep insight into how cups works.
