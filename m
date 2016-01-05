From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Rename NixOS option names: 'host' to 'listenAddress'
Date: Tue, 05 Jan 2016 11:54:10 +0000
Message-ID: <11920.c168980482@nixpkgs.nixlore.dev>
In-Reply-To: <11920@nixpkgs.nixlore.dev>
References: <11920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11920#issuecomment-168980482
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I am slightly worried that by merging these changes we'll wreak total havoc on people's machines with all kinds of network services being broken, etc. 

Anyhow, the patch has its heart at the right place, IMHO, and I don't see how we'll ever be able to discover any omissions unless we actually use the new code ... so I figure I'll put on my flame-resistant armor and see what happens. :pray:
