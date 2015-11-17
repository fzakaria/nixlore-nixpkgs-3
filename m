From: "musteresel" <musteresel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x3270: init at 3.4ga9
Date: Tue, 17 Nov 2015 18:30:17 +0000
Message-ID: <11080.c157461308@nixpkgs.nixlore.dev>
In-Reply-To: <11080@nixpkgs.nixlore.dev>
References: <11080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11080#issuecomment-157461308
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pSub I added the licence as well as corrected the description. I amended the "main commit" with these changes. The homepage of the tool does provide source tarballs of the current stable release. I thought that using the tag from the repository would be the more stable approach, but I added another commit using fetchurl and this tarball instead. Though I cannot test it locally on my machine atm.
