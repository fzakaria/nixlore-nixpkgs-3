From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: replace the dbPassword option with dbPasswordFile
Date: Tue, 21 Mar 2017 02:15:14 +0000
Message-ID: <24146.c287956089@nixpkgs.nixlore.dev>
In-Reply-To: <24146@nixpkgs.nixlore.dev>
References: <24146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24146#issuecomment-287956089
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin I changed my mind and followed your preference. `dbPasswordFile` now defaults to a file in the Nix store with the value of `dbPassword`. I added documentation to warn users about the security issues.

The nice thing is that this is also backwards compatible.
