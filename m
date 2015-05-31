From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd timesync services crashes with failed assertion
Date: Sun, 31 May 2015 05:19:03 +0000
Message-ID: <5913.c107128581@nixpkgs.nixlore.dev>
In-Reply-To: <5913@nixpkgs.nixlore.dev>
References: <5913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5913#issuecomment-107128581
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what that directory does but it is created in the upstream systemd-tmpfiles configuration, which wedoesn't use. I suppose we should.
