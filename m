From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Unable to find an etc directory with fstab" upon launching NixOS on EC2
Date: Wed, 22 Feb 2023 10:05:52 +0000
Message-ID: <71770.c1439742597@nixpkgs.nixlore.dev>
In-Reply-To: <71770@nixpkgs.nixlore.dev>
References: <71770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71770#issuecomment-1439742597
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who come across this: you should use `aws ec2 import-snapshot`, not `aws ec2 import-image`
