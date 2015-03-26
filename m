From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: Set cabundle in configure. Closes #3382
Date: Thu, 26 Mar 2015 10:30:10 +0000
Message-ID: <3384.c86443777@nixpkgs.nixlore.dev>
In-Reply-To: <3384@nixpkgs.nixlore.dev>
References: <3384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3384#issuecomment-86443777
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If #3382 is still an issue, it seems a different solution should be found than hardcoding the CA bundle _by default_ (having the option is certainly fine with me). The bundle is just data that don't need to cause rebuilds, and it's also used by other packages than just curl.
