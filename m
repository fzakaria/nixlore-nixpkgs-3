From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable vsyscalls by default
Date: Fri, 28 Apr 2017 15:35:35 +0000
Message-ID: <25289.c298031217@nixpkgs.nixlore.dev>
In-Reply-To: <25289@nixpkgs.nixlore.dev>
References: <25289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25289#issuecomment-298031217
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that non-legacy shouldn't use vsyscalls, recent glibc use vDSO instead.
