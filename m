From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP! dropbox: fix IOError
Date: Sat, 16 Dec 2017 01:57:21 +0000
Message-ID: <32726.c352152333@nixpkgs.nixlore.dev>
In-Reply-To: <32726@nixpkgs.nixlore.dev>
References: <32726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32726#issuecomment-352152333
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does dropbox call really the `zip` command? `zipimport` itself seems to implement the zip format on its own rather then shell out. I assume zlib or so is missing somewhere.
