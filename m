From: "6AA4FD" <6AA4FD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Tue, 28 Apr 2020 22:45:39 +0000
Message-ID: <71283.c620894235@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-620894235
X-GitHub-Login: 6AA4FD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- pkgs.jack2 is now on 1.9.14
- Currently working on porting musnix kernel (RT patch, custom options). Is it reasonable for us to  support only our own rt kernel, or should we try to provide end-users a kernelPatch to apply to the stable one?
