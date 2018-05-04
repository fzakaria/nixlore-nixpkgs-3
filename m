From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Group `netdev` is missing when using Avahi
Date: Fri, 04 May 2018 11:06:26 +0000
Message-ID: <5404.c386569034@nixpkgs.nixlore.dev>
In-Reply-To: <5404@nixpkgs.nixlore.dev>
References: <5404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5404#issuecomment-386569034
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch What do you mean being replaced by systemd? There's still lots of modules and hardware devices that still advise udev rules that use the plugdev group. We should either document that users should probably have the plugdev group by default, or standardise the handling of USB device modules and the groups/authentication system they use.
