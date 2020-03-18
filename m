From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: depmod could not open directory /lib/modules/4.13.3
Date: Wed, 18 Mar 2020 10:21:02 +0000
Message-ID: <30142.c600538928@nixpkgs.nixlore.dev>
In-Reply-To: <30142@nixpkgs.nixlore.dev>
References: <30142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30142#issuecomment-600538928
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind `modprobe <driver> --show-depends` is the correct command for that. Then I agree the issue is that it is available
