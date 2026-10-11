From: "RAVENz46" <RAVENz46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.2.0, switch to rust runtime
Date: Sun, 11 Oct 2026 23:43:28 +0000
Message-ID: <572500.c6115228822@nixpkgs.nixlore.dev>
In-Reply-To: <572500@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500#issuecomment-6115228822
X-GitHub-Login: RAVENz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261011234328.QuAL-PkJG2ZHdJCHHE8a9PfGVmNf_u_vkdYamg-7D9g@z>

@starcraft66 
I apologize for the misunderstanding.
Vmm-user-pool.patch is designed for the declarative creation of users, but it is essentially unnecessary if `users.mutableUsers = true` is set. Given the maintenance overhead, it would likely be better not to include it in nixpkgs.
