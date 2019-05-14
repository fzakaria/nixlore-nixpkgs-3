From: "akru" <akru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.5.7 -> 0.5.8
Date: Tue, 14 May 2019 05:03:49 +0000
Message-ID: <60539.c492079821@nixpkgs.nixlore.dev>
In-Reply-To: <60539@nixpkgs.nixlore.dev>
References: <60539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60539#issuecomment-492079821
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sifmelcara yes, when supporting it makes a trouble we can just disable it for Darwin.

UPDATE: I think it’s not so bad idea to move shared libs to separate package, for example with ‘libsolidity’ name. We can set Linux only target for it.
