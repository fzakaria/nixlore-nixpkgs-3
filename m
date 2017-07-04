From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-root-data: init at 2017-06-16
Date: Tue, 04 Jul 2017 11:53:48 +0000
Message-ID: <26613.c312858791@nixpkgs.nixlore.dev>
In-Reply-To: <26613@nixpkgs.nixlore.dev>
References: <26613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26613#issuecomment-312858791
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0xABAB There is no default location for the root anchors, so on non-NixOS systems we won't be able to find them. Therefore it should be implemented in nixpkgs itself rather than a NixOS module.
