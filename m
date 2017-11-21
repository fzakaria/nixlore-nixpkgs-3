From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixopsUnstable: don't depend on external URLs
Date: Tue, 21 Nov 2017 11:44:29 +0000
Message-ID: <31869.c346002337@nixpkgs.nixlore.dev>
In-Reply-To: <31869@nixpkgs.nixlore.dev>
References: <31869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31869#issuecomment-346002337
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Domen, is import-from-derivation frowned upon? Why wouldn't this work on hydra? Note that the following works `nix-build -A nixopsUnstable --option build-use-sandbox true`.
