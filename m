From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImageWithNixDb fails due to wrong permissions
Date: Sun, 23 Dec 2018 09:39:43 +0000
Message-ID: <52713.c449624979@nixpkgs.nixlore.dev>
In-Reply-To: <52713@nixpkgs.nixlore.dev>
References: <52713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52713#issuecomment-449624979
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's due to concatenation.
Could you try to isolate the element in your `cache` list which is responsible of this error?
It would be nice if we could reproduce your issue.
