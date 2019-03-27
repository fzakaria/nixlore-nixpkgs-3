From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add textlint rules and plugins
Date: Wed, 27 Mar 2019 23:04:57 +0000
Message-ID: <54443.c477380216@nixpkgs.nixlore.dev>
In-Reply-To: <54443@nixpkgs.nixlore.dev>
References: <54443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54443#issuecomment-477380216
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I were doing this myself and guessing, I'd probably just make all the rules _dependencies_ of `textlint` and hope that that'd be enough to get them loaded. That does make it less granular, where rule installation becomes all or nothing. Maybe there's a better way.
