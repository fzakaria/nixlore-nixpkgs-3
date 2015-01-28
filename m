From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we make "mtr" use a setuid wrapper?
Date: Wed, 28 Jan 2015 21:19:04 +0000
Message-ID: <6034.c71918153@nixpkgs.nixlore.dev>
In-Reply-To: <6034@nixpkgs.nixlore.dev>
References: <6034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6034#issuecomment-71918153
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer to leave as few setuid binaries as possible on the system and
let individuals enable setuid for things like MTR.
On Jan 28, 2015 12:01 PM, "Christian Theune" notifications@github.com
wrote:

> I guess the change would basically mean:
> 
> security.setuidPrograms = [ "mtr" ];
> 
> Is there anything speaking against this?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6034.
