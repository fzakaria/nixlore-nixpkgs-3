From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneclient{,-unwrapped}: init at 2.16.0
Date: Fri, 18 Dec 2026 16:09:55 +0000
Message-ID: <545530.c7846056826@nixpkgs.nixlore.dev>
In-Reply-To: <545530@nixpkgs.nixlore.dev>
References: <545530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545530#issuecomment-7846056826
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218160955.NhZGk7rSWIAqRVs_ZOmgpSmbD_FjFPnWM83LDxn9Bxw@z>

Since OneClient now supports any MC version and modloader, I have split into wrapped and unwrapped packages following prismlauncher's structure.

My nixpkgs-review gh action can't build this as it doesn't have sufficient memory, but I have tested manually on x86_64-linux and aarch64-darwin
