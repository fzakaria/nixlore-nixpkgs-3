From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp_ethereum: mark as broken
Date: Thu, 01 Mar 2018 11:07:25 +0000
Message-ID: <36156.c369558279@nixpkgs.nixlore.dev>
In-Reply-To: <36156@nixpkgs.nixlore.dev>
References: <36156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36156#issuecomment-369558279
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gumb0 makes sense, we upgraded to gcc7 because of Spectre. We could also opt out cpp-ethereum if it needs more time for that.
