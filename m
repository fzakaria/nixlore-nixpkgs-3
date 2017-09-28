From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fish has 'hostname' as an undeclared runtime dependency
Date: Thu, 28 Sep 2017 18:05:00 +0000
Message-ID: <29905.c332917460@nixpkgs.nixlore.dev>
In-Reply-To: <29905@nixpkgs.nixlore.dev>
References: <29905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29905#issuecomment-332917460
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more information: This is a freshly installed OVH VPS with NixOS 17.03 - it seems like fish has an unmet runtime dependency here, though it seems like the package defines it properly... not sure what causes this therefor.
