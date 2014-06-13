From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Fri, 13 Jun 2014 04:45:16 +0000
Message-ID: <2821.c45975486@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-45975486
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can. Basically the longer UUID is using things like Base 2. It gets encoded into Base 85 resulting in a shorter by character string, but it can easily be reverted back to Base 2 to get the longer string. This is how IPv6 works where the base2 representation is long, but the hexadecimal is shorter. Basically you're not "compressing" the string, you're encoding it...

Unless I'm misunderstanding something.
