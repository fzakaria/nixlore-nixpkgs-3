From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initial ghidra-9.0
Date: Wed, 13 Mar 2019 15:31:45 +0000
Message-ID: <56959.c472473871@nixpkgs.nixlore.dev>
In-Reply-To: <56959@nixpkgs.nixlore.dev>
References: <56959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56959#issuecomment-472473871
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really can't help but start the bikeshed that that's not an RCE, but sure I don't see why we can't make it default to not exposing it over the regular network, but people should ideally have a firewall running anyway?

(edit: wording)
