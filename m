From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeModulesClosure referencing nonsensical modules
Date: Tue, 06 Aug 2019 09:44:47 +0000
Message-ID: <57421.c518595961@nixpkgs.nixlore.dev>
In-Reply-To: <57421@nixpkgs.nixlore.dev>
References: <57421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57421#issuecomment-518595961
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if there is a specific reason why that script uses `modprobe` instead of parsing the output of
```modinfo -b $kernel -F depends -k $version $module```..
