From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fileSystems.<name>.autoFormat doesn't work for certain fsType's without specifying formatOptions
Date: Sun, 10 Sep 2017 10:46:52 +0000
Message-ID: <29140.c328334595@nixpkgs.nixlore.dev>
In-Reply-To: <29140@nixpkgs.nixlore.dev>
References: <29140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29140#issuecomment-328334595
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/2587 addresses a similar issue (only related to non-partition devices, rather than "unfortunate" filesystems). I suppose I'll try to extend that solution and submit a pull request...
