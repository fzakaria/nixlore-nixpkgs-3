From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duplicati: add port and datafolder options
Date: Sat, 26 May 2018 08:55:24 +0000
Message-ID: <41057.c392247883@nixpkgs.nixlore.dev>
In-Reply-To: <41057@nixpkgs.nixlore.dev>
References: <41057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41057#issuecomment-392247883
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Thanks for the review. You are right the datafolder is only used to store the state of the backups so it could be hardcoded as it would not be a big deal.
