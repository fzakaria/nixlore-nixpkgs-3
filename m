From: "jglukasik" <jglukasik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Use repo tree as nixpkgs
Date: Fri, 11 Oct 2019 02:07:08 +0000
Message-ID: <69351.r300436464@nixpkgs.nixlore.dev>
In-Reply-To: <69351@nixpkgs.nixlore.dev>
References: <69351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69351#pullrequestreview-300436464
X-GitHub-Login: jglukasik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I also ran into this problem of using the old system-installed node2nix instead of the latest version. I confirm that this change works as intended (as long as its ran from the correct directory)

Reviewed-by: jglukasik <jglukasik@users.noreply.github.com>
