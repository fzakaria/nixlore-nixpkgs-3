From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `host` fails on 18.03
Date: Fri, 30 Mar 2018 17:09:50 +0000
Message-ID: <38072.c377572635@nixpkgs.nixlore.dev>
In-Reply-To: <38072@nixpkgs.nixlore.dev>
References: <38072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38072#issuecomment-377572635
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the `drill` command from `ldns` seems to have no problem with these `resolv.conf` files, if you need something to use right now.  Arch apparently moved to using that for their dns CLI needs a while back: https://www.archlinux.org/todo/dnsutils-to-ldns-migration .
