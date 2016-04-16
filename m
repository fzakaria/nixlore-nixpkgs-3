From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: allow disabling btrfs and devicemapper
Date: Sat, 16 Apr 2016 22:58:30 +0000
Message-ID: <14767.c210920866@nixpkgs.nixlore.dev>
In-Reply-To: <14767@nixpkgs.nixlore.dev>
References: <14767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14767#issuecomment-210920866
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm slightly torn on the difference between making btrfs and devicemapper nullable parameters, whereas enableLxc is also there as a boolean for something very similar.  Not sure if it's worth reconciling the two or not, though.
