From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should simple setcap/setuid modules be kept in NixOS?
Date: Sat, 17 Nov 2018 06:38:59 +0000
Message-ID: <50480.c439593127@nixpkgs.nixlore.dev>
In-Reply-To: <50480@nixpkgs.nixlore.dev>
References: <50480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50480#issuecomment-439593127
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>- programs.wireshark

A good example, I guess, especially given that best practice is probably tcpdump for straightforward privileged capture and wireshark (maybe even sandboxed) for dissection of packets without fear of One More Wireshark Dissector Bug leading to something bad done as root…
