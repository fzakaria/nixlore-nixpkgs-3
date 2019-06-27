From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] phpfpm: do not run anything as root
Date: Thu, 27 Jun 2019 17:13:48 +0000
Message-ID: <63156.c506433705@nixpkgs.nixlore.dev>
In-Reply-To: <63156@nixpkgs.nixlore.dev>
References: <63156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63156#issuecomment-506433705
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing through bits and bobs and yeah, I can't seem to find any breakage. So I think we should pull it in and hope that people report errors if something breaks.
