From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.dnsExtensionMechanism = true as default breaks my DNS queries in 17.03
Date: Mon, 24 Apr 2017 07:44:31 +0000
Message-ID: <24433.c296560847@nixpkgs.nixlore.dev>
In-Reply-To: <24433@nixpkgs.nixlore.dev>
References: <24433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24433#issuecomment-296560847
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally this should only depend on the DNS resolvers that you use (in your router, from your ISP, ...), but some on-path devices might also try to interpret packets and do something.

Adding a line in there seems a good idea.
