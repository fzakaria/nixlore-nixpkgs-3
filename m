From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airwindows: init at 20-08-2018
Date: Thu, 23 Aug 2018 20:32:31 +0000
Message-ID: <45430.c415561605@nixpkgs.nixlore.dev>
In-Reply-To: <45430@nixpkgs.nixlore.dev>
References: <45430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45430#issuecomment-415561605
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build checked locally. But I think the package should be classified as unfree as it requires the unfree SDK. You cannot mark only the SDK as unfree since is only a local derivation, not a separate package in nixpgs. The way it is structured now, `airwindows` is unfree.
