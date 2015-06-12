From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure NixOS from EC2 user-data
Date: Fri, 12 Jun 2015 03:30:45 +0000
Message-ID: <7370.c111341616@nixpkgs.nixlore.dev>
In-Reply-To: <7370@nixpkgs.nixlore.dev>
References: <7370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7370#issuecomment-111341616
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I have a VM test in place that makes sure that the NixOps-style userdata still works, I'm going to go ahead and merge this, treating the "configure from userdata" portion as a "beta". Beta in the sense that I'm still not sure what the best way to do it is, but I want to iterate on it a bit and it'll be easier to do once I have something concrete that's building and multiple people can experiment with.
