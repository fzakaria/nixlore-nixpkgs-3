From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hardinfo2: give the root helper the tools it needs
Date: Sat, 26 Dec 2026 11:42:27 +0000
Message-ID: <560671.c8092101603@nixpkgs.nixlore.dev>
In-Reply-To: <560671@nixpkgs.nixlore.dev>
References: <560671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560671#issuecomment-8092101603
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `nixosTests.hardinfo2`. It starts the service in a VM and checks that the data files are there, and it fails without the wrapper.
