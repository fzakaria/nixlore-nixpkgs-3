From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add io.js
Date: Wed, 11 Feb 2015 09:59:02 +0000
Message-ID: <6234.c73857060@nixpkgs.nixlore.dev>
In-Reply-To: <6234@nixpkgs.nixlore.dev>
References: <6234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6234#issuecomment-73857060
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I just think `NODE_PATH` is not needed to build io.js. I could build io.js successfully without the `setupHook`, and also install (and run) `iojsPackages.mocha`.

Also there's no `lib/node_modules` directory in the io.js archive (nor in Node.js current archive), though I'm not sure tu really understand `setupHook`s. :/
