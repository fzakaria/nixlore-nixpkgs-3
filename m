From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [17.09] bcc tools segfault
Date: Fri, 29 Sep 2017 16:39:48 +0000
Message-ID: <29913.c333176493@nixpkgs.nixlore.dev>
In-Reply-To: <29913@nixpkgs.nixlore.dev>
References: <29913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29913#issuecomment-333176493
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info! Unfortunately the problem seems to persist. I've been able to reproduce on a VM with a minimal configuration: https://gist.github.com/4f86dfedc913d437b2660e3145e51b62 (my current NixOS version is 17.09beta1314.dc4750b3c3). The problem seems to be the same with the 4.13 kernel and the default 4.9 kernel.
