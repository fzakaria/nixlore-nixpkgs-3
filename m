From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable Kerberos by default for OpenSSH
Date: Mon, 29 Jan 2018 07:44:58 +0000
Message-ID: <34348.c361163715@nixpkgs.nixlore.dev>
In-Reply-To: <34348@nixpkgs.nixlore.dev>
References: <34348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34348#issuecomment-361163715
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries @grahamc. The two other things I wanted to check were that the top-level `openssh_hpn` package builds, and also to run the `openssh.nix` NixOS test. I ran those both just now with a fresh staging and they both succeeded. Since SSH is critical for remote connectivity, I prefer to be thorough before merging updates.

I think this could also merit a line or two in the release notes.
