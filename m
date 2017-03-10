From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many Travis tests are failing due to xen not working on i686
Date: Fri, 10 Mar 2017 15:25:58 +0000
Message-ID: <23690.c285697237@nixpkgs.nixlore.dev>
In-Reply-To: <23690@nixpkgs.nixlore.dev>
References: <23690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23690#issuecomment-285697237
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, actually this means the NixOS manual doesn't evaluate on i686. Sounds like the `nixos/modules/virtualisation/xen-dom0.nix` module should be disabled on i686.
