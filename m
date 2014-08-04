From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable NetworkManager on the graphical, live installation image
Date: Mon, 04 Aug 2014 19:04:00 +0000
Message-ID: <3433.c51102819@nixpkgs.nixlore.dev>
In-Reply-To: <3433@nixpkgs.nixlore.dev>
References: <3433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3433#issuecomment-51102819
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as we can easily disable it, I don't care.
Last time I checked, I really hated it as it took over lots of things like dhcpcd, interfered with openvpn and bridges and did not work together nicely with systemd's targets and services. On top of that there was virtually no documentation. Perhaps things got better since then, but I really don't see what people are looking for beyond a simple wifi scan > choose > enter passphrase UI with a memory of previously used APs.
