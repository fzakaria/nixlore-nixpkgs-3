From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardware-accelerated Firefox crashes with SHADER COMPILATION FAILED
Date: Tue, 23 Oct 2018 00:20:18 +0000
Message-ID: <48679.c432037439@nixpkgs.nixlore.dev>
In-Reply-To: <48679@nixpkgs.nixlore.dev>
References: <48679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48679#issuecomment-432037439
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed. Turns out there were some incorrect options set in `~/.drirc`.
