From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "TOS hash mismatch" when using acme / simp_le / letsencrypt
Date: Tue, 09 Aug 2016 20:19:26 +0000
Message-ID: <17455.c238677906@nixpkgs.nixlore.dev>
In-Reply-To: <17455@nixpkgs.nixlore.dev>
References: <17455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17455#issuecomment-238677906
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, backported. Will be in the 16.03 channel soon.

I'll keep this issue open because I want an to add an option for 16.09 to specify the TOS hash in the `security.acme` module.
