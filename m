From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haproxy: Cleaning up and enable LUA and PCRE
Date: Thu, 16 Mar 2017 22:10:33 +0000
Message-ID: <23901.c287206510@nixpkgs.nixlore.dev>
In-Reply-To: <23901@nixpkgs.nixlore.dev>
References: <23901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23901#issuecomment-287206510
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for trying the build on Darwin @LnL7. I guess it means no Lua support for `haproxy` on Darwin :)

Options could be a way to tackle this. But PCRE (at least) should be there by default.
