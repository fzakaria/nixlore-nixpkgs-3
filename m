From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fixDarwinDylibNames fails for some libraries
Date: Thu, 23 May 2019 17:52:24 +0000
Message-ID: <59925.c495319992@nixpkgs.nixlore.dev>
In-Reply-To: <59925@nixpkgs.nixlore.dev>
References: <59925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59925#issuecomment-495319992
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, I noticed some libraries in samba were read-only and I assumed they were like that at fixup time. So the issue is elsewhere, I think I know the real problem. I'll open a separate issue, thanks.
