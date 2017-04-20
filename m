From: "mbirkis" <mbirkis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5: cannot login after update
Date: Thu, 20 Apr 2017 10:31:55 +0000
Message-ID: <25034.c295674067@nixpkgs.nixlore.dev>
In-Reply-To: <25034@nixpkgs.nixlore.dev>
References: <25034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25034#issuecomment-295674067
X-GitHub-Login: mbirkis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more troubleshooting, and if I switch from slim to sddm it started working again.
sddm working on version: 17.03.1013.bc11395603 (Gorilla)
slim not working on the same version.
