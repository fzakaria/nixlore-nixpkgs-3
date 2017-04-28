From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable vsyscalls by default
Date: Fri, 28 Apr 2017 15:36:52 +0000
Message-ID: <25289.c298031511@nixpkgs.nixlore.dev>
In-Reply-To: <25289@nixpkgs.nixlore.dev>
References: <25289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25289#issuecomment-298031511
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that implies that statically linked programs that rely on virtual syscalls flat out won't work with this.
