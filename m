From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winePackages.fonts: init at 4.0
Date: Mon, 17 Jun 2019 15:46:48 +0000
Message-ID: <63044.c502739882@nixpkgs.nixlore.dev>
In-Reply-To: <63044@nixpkgs.nixlore.dev>
References: <63044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63044#issuecomment-502739882
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overhead of performing two separate builds instead of one with an output seems to be quite small here. Considering one build is much faster compared to the other, I think it is fine to have them separated.
