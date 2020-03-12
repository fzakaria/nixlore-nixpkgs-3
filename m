From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/graphite: delete.
Date: Thu, 12 Mar 2020 22:46:23 +0000
Message-ID: <82371.c598465296@nixpkgs.nixlore.dev>
In-Reply-To: <82371@nixpkgs.nixlore.dev>
References: <82371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82371#issuecomment-598465296
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically, I didn't feel confident that I could remove the CVE-ridden parts of the module and still leave something usable/useful behind. And given that nobody fixed this module even though it's been depending on insecure stuff for >1y tells me nobody seems to be using it... So I defaulted to cleaning it up and leaving a clean slate for someone to re-add support in the future.
