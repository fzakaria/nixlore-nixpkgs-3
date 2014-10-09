From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Suitable clang stdenv for Darwin
Date: Thu, 09 Oct 2014 14:14:02 +0000
Message-ID: <3661.c58515181@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661#issuecomment-58515181
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a quick update to those following, I have been convinced that this can be done in a completely free (if possibly still slightly impure) manner and am excited to get some time to make it happen. Will likely keep using apple's developer tools distribution to iron out the kinks and then try to switch stage1 and our bootstrap compiler out with free stuff :)

> On Oct 8, 2014, at 13:51, Ian-Woo Kim notifications@github.com wrote:
> 
> @copumpkin I have the following message now. Is this downloading necessary?
> 
> You need an adc_user attribute in your config to download files from Apple Developer Connection
> Thank you for your work!
> 
> —
> Reply to this email directly or view it on GitHub.
