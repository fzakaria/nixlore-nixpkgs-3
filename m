From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsodium: 1.0.6 -> 1.0.8
Date: Thu, 03 Mar 2016 14:24:06 +0000
Message-ID: <13615.c191782783@nixpkgs.nixlore.dev>
In-Reply-To: <13615@nixpkgs.nixlore.dev>
References: <13615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13615#issuecomment-191782783
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably ok. I hesitate to merge only because the new version enlarges the set of api functions that will fail to compile unless their return value is checked.
