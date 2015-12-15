From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ansible package marked as "broken" on nixos
Date: Tue, 15 Dec 2015 07:00:26 +0000
Message-ID: <11722.c164663470@nixpkgs.nixlore.dev>
In-Reply-To: <11722@nixpkgs.nixlore.dev>
References: <11722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11722#issuecomment-164663470
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ahh, 
`platforms = with platforms; [ linux darwin]`
should be
`platforms = with platforms; linux ++ darwin;`
