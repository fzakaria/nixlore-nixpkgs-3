From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] kicad: cleanup, fix and update
Date: Wed, 04 Dec 2019 20:24:17 +0000
Message-ID: <74259.c561823524@nixpkgs.nixlore.dev>
In-Reply-To: <74259@nixpkgs.nixlore.dev>
References: <74259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74259#issuecomment-561823524
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with this PR i add those paths to the wrapper
from a quick test,
it looks like it uses those in favour of the .config ones
it even looks like it doesn't save them, which is probably preferred in this case
