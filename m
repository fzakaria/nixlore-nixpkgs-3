From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils update to 2.23.2 breaks builds
Date: Fri, 04 Apr 2014 06:01:53 +0000
Message-ID: <909.c39534227@nixpkgs.nixlore.dev>
In-Reply-To: <909@nixpkgs.nixlore.dev>
References: <909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/909#issuecomment-39534227
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea why this happens, which is the main problem, and the reason why it's unrealistic for 14.04 (there are more important issues to catch, I think)

After I was looking into it ~7 months ago, the only thing occurring to me is to bisect binutils between 2.23.1 and 2.23.2. That could be relatively easy, only it would require many days of build time. After seeing the specific change, there should be a better chance to find what's going on (and e.g. revert that commit for the time being).
