From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nividia Drivers with Linux 5.1 are broken
Date: Fri, 10 May 2019 18:56:49 +0000
Message-ID: <61165.c491395981@nixpkgs.nixlore.dev>
In-Reply-To: <61165@nixpkgs.nixlore.dev>
References: <61165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61165#issuecomment-491395981
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vm_fault errors are due to: https://github.com/torvalds/linux/commit/3d3539018d2cbd12e5af4a132636ee7fd8d43ef0
After this fix there are errors due to: https://github.com/torvalds/linux/commit/fcd70cd36b9bf697122538c9e38e8cf954b2342b
I'm currently testing a fix that I made on my own.
