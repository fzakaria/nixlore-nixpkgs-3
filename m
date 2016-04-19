From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sssd: init at 1.13.3
Date: Tue, 19 Apr 2016 20:35:47 +0000
Message-ID: <14697.c212116911@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697#issuecomment-212116911
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the rationale for not wanting to use ld.so.conf in this way? To me it seemed like the ideal way to add to the library search path without having to patch glibc, since this search capability is already built into glibc.
