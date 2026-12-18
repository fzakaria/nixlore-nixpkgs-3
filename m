From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Fri, 18 Dec 2026 16:16:37 +0000
Message-ID: <603760.c7846260510@nixpkgs.nixlore.dev>
In-Reply-To: <603760@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#issuecomment-7846260510
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218161637.n3K7lq5cYaQcbFlMPZVPkrW5hMuZESRI54uOVdhrP28@z>

> @RaitoBezarius if I understand correctly, that'd mean keeping both implementations side-by-side for now, correct? I can hook that up accordingly if having some amount of duplication in the interim isn't a concern

Correct, duplication is fine as long as it's clearly delimited and easy to remove to simply drop the deprecated interface.
