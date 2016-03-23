From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zam-plugins: sha256 changed
Date: Wed, 23 Mar 2016 15:27:36 +0000
Message-ID: <14135.c200393950@nixpkgs.nixlore.dev>
In-Reply-To: <14135@nixpkgs.nixlore.dev>
References: <14135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14135#issuecomment-200393950
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not comfortable merging this without at least a cursory investigation into why the hash changed. If we blindly update the hashes, there's not much point in having them.
