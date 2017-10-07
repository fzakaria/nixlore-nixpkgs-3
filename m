From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pelican: pelican-quickstart created sites depend on installed bash version
Date: Sat, 07 Oct 2017 00:45:51 +0000
Message-ID: <30116.c334898981@nixpkgs.nixlore.dev>
In-Reply-To: <30116@nixpkgs.nixlore.dev>
References: <30116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30116#issuecomment-334898981
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to see what would have been autopatched? One problem is that if upstream adds new scripts they might be overlooked.

Could dontPatchShebangs take a list of files to skip?
