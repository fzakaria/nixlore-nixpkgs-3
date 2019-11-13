From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Wed, 13 Nov 2019 17:28:26 +0000
Message-ID: <50891.c553510419@nixpkgs.nixlore.dev>
In-Reply-To: <50891@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#issuecomment-553510419
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Updated to meet the specification made in the prior discussion. The functionality computing the data format and the input format is now separated from each other. So, this input format (varargs functions taking DNS record fields and converting them into the data format needed by the DNS server) should now be suitable for other DNS servers, as well.

Please see the nixos test for an example.
