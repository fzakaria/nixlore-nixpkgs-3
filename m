From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages: recursive dependencies are broken again
Date: Tue, 02 Dec 2014 15:48:29 +0000
Message-ID: <5205.c65251310@nixpkgs.nixlore.dev>
In-Reply-To: <5205@nixpkgs.nixlore.dev>
References: <5205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5205#issuecomment-65251310
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't investigated this issue yet, but the good news is that my
experimental npm2nix does seem to successfully deploy bower. Maybe you
should give that a try?

Regards,

Sander

On Tue, Dec 2, 2014 at 3:35 PM, Jaka Hudoklin notifications@github.com
wrote:

> Any idea? @svanderburg https://github.com/svanderburg @lethalman
> https://github.com/lethalman @matejc https://github.com/matejc
> @iElectric https://github.com/iElectric
>
> offlinehacker:master/ (master*) $ result/bin/bower                                                                                                            [15:32:29]
>
> module.js:340
>     throw err;
>           ^
> Error: Cannot find module 'es5-ext/object/assign'
>     at Function.Module._resolveFilename (module.js:338:15)
>     at Function.Module._load (module.js:280:25)
>     at Module.require (module.js:364:17)
>     at require (module.js:380:17)
>     at Object.<anonymous> (/nix/store/308750pf9r6p82p529xjlibrn1xpmv45-node-d-0.1.1/lib/node_modules/d/index.js:3:21)
>     at Module._compile (module.js:456:26)
>     at Object.Module._extensions..js (module.js:474:10)
>     at Module.load (module.js:356:32)
>     at Function.Module._load (module.js:312:12)
>     at Module.require (module.js:364:17)
> offlinehacker:master/ (master*) $
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5205.
