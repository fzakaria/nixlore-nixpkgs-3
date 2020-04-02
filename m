From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Thu, 02 Apr 2020 15:48:44 +0000
Message-ID: <82920.c607928340@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-607928340
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmilata I'm looking at the upstream `interface_config.js` and as far as I can tell it's exactly as "javascript-containing-JSON" as `config.js` itself is. Is your concern just that it defines a _lot_ more variables?

In that case, the only sensible way might be a dirty trick with custom JS and some creative use of `Object.assign()`...

Do want to add that I also tested this, it works great, and I would really like to be able to define `interface_config.js` as well.
