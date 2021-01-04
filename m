From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Mon, 04 Jan 2021 06:53:20 +0000
Message-ID: <85827.c753793668@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#issuecomment-753793668
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I've pushed commits that:
- mostly address the review comments here
- add a README.md as informal documentation, and a step towards eventually documenting it in the nixpkgs manual
- bump/release resholve 0.4.0 to track the breaking namespace change (the Nix API is included there as well; no other functionality change over the 0.3.0)
