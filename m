From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashrom: 1.1 -> 1.2
Date: Wed, 12 Feb 2020 16:09:21 +0000
Message-ID: <79906.c585281029@nixpkgs.nixlore.dev>
In-Reply-To: <79906@nixpkgs.nixlore.dev>
References: <79906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79906#issuecomment-585281029
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are currently building fwupd without flashrom on aarch64, the failure appears to be unrelated (hscolour transitive dependency failed). It would be nice if flashrom was fixed on aarch64 but it is not on my list of priorities.
