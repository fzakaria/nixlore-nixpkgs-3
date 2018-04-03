From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Display managers do not work with multiple displays
Date: Tue, 03 Apr 2018 17:14:42 +0000
Message-ID: <38396.c378327050@nixpkgs.nixlore.dev>
In-Reply-To: <38396@nixpkgs.nixlore.dev>
References: <38396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38396#issuecomment-378327050
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made it work. I suggest installation instructions be updated to mention that nvidia driver not only provides better 3D acceleration, but also is absolutely necessary for multi-display setup. So the fix is to set: `service.xserver.videoDrivers = [“nvidia”]`. Important info!
