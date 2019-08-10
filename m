From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tinc: Service fails to restart on host configuration changes
Date: Sat, 10 Aug 2019 12:24:33 +0000
Message-ID: <66431.c520144920@nixpkgs.nixlore.dev>
In-Reply-To: <66431@nixpkgs.nixlore.dev>
References: <66431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66431#issuecomment-520144920
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this problem while debugging #66432 and another issue, as tinc would not pick up the host file changes at all. So yeah, I'd say that it's still necessary - I don't know if tinc is *supposed* to automatically detect host configuration changes, but if it is, then that functionality is broken :)
