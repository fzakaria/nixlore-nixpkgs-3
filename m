From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: gpu process crashing on startup with amdgpu
Date: Wed, 23 Dec 2026 00:31:39 +0000
Message-ID: <605771.c7973499260@nixpkgs.nixlore.dev>
In-Reply-To: <605771@nixpkgs.nixlore.dev>
References: <605771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605771#issuecomment-7973499260
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223003139.SCmH8g3NYPj6V0a6WOY0Tbedvdzp-IKw8pk_b3AIHYI@z>

Vivaldi shows `Vivaldi 8.3.4191.64 / Chrome 156.0.8078.161` for me, for that test version. I'd have to close all my apps to move back to the installed version... maybe tomorrow.  

Would you mind testing the version built in https://github.com/NixOS/nixpkgs/pull/605935, as described in the "how to test this update" section? I started mine via KRunner. 

Do you have your nixos config public? 

Edit: Any chance you configured some global env vars, for ozone-enforcement in electron apps or similar?
