From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: fix for CVE-2018-18088
Date: Sat, 08 Dec 2018 12:05:45 +0000
Message-ID: <51104.c445454322@nixpkgs.nixlore.dev>
In-Reply-To: <51104@nixpkgs.nixlore.dev>
References: <51104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51104#issuecomment-445454322
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@periklis Thank you! I've cherry-picked in a4700aa526c2de1e4dc234215fdee5bc3c8ea4e5 (and renamed the patch so that the other CVE addressed by it will be handled properly by vulnix), and backported in b3aff3a0400a609e5c1415dc6e9b945948175454.
