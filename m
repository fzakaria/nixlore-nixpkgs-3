From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bind fails to install on OS X (darwin)
Date: Thu, 12 May 2016 22:33:18 +0000
Message-ID: <15279.c218904971@nixpkgs.nixlore.dev>
In-Reply-To: <15279@nixpkgs.nixlore.dev>
References: <15279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15279#issuecomment-218904971
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not that commit since that touches `openssl-chacha` and not the normal `openssl`. But maybe this helps: https://github.com/dezgeg/nixpkgs/commit/9d4e7515af1d501cbd65997ec421121d16939020 (I don't have Darwin to test)
