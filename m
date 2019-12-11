From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 78: cookie-0.4.5: 1 advisory
Date: Wed, 11 Dec 2019 14:59:06 +0000
Message-ID: <75497.c564583923@nixpkgs.nixlore.dev>
In-Reply-To: <75497@nixpkgs.nixlore.dev>
References: <75497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75497#issuecomment-564583923
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ the package being reported here is `haskellPackages.cookie` as there isn't one at the top level and that one would match the reported version. The CVE itself is regarding a Rust crate though so it's not applicable here.
