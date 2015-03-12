From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ceph error
Date: Thu, 12 Mar 2015 17:18:56 +0000
Message-ID: <6773.c78534714@nixpkgs.nixlore.dev>
In-Reply-To: <6773@nixpkgs.nixlore.dev>
References: <6773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6773#issuecomment-78534714
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, you need that too to provide the mount.ceph binary.
On Mar 12, 2015 10:16 AM, "Arseniy Seroka" notifications@github.com wrote:

> If I use boot.kernelModules = [ "ceph" ] I dont have to have ceph in
> systemPackages?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6773#issuecomment-78533969.
