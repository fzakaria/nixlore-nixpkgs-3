From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support Linux audit subsystem
Date: Mon, 18 Apr 2016 13:22:42 +0000
Message-ID: <11864.c211376872@nixpkgs.nixlore.dev>
In-Reply-To: <11864@nixpkgs.nixlore.dev>
References: <11864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11864#issuecomment-211376872
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds good enough to me or do you want to keep working on this ? What would having `auditd` running bring over having `journald`, more query capabilities ? Audit logs really should be shipped away from the machine IMO if you want to build any case of reliable post-mortem, and then they are going to sit in another DB anyways.
