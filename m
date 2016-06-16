From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: fix allow alternative nixos paths
Date: Thu, 16 Jun 2016 20:24:35 +0000
Message-ID: <15967.c226602919@nixpkgs.nixlore.dev>
In-Reply-To: <15967@nixpkgs.nixlore.dev>
References: <15967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15967#issuecomment-226602919
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case where no path is passed, it should have the exact same behaviour as before.
