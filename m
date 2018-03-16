From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mono50 doesn't include msbuild
Date: Fri, 16 Mar 2018 17:02:59 +0000
Message-ID: <29817.c373779634@nixpkgs.nixlore.dev>
In-Reply-To: <29817@nixpkgs.nixlore.dev>
References: <29817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29817#issuecomment-373779634
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I found out when I asked about the switchover: https://github.com/mono/mono/issues/7068

It sounds like we should just create a `dotnetPackages.msbuild` and let them move independently.
