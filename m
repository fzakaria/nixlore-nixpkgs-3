From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bye bye MD5
Date: Tue, 24 Jan 2017 18:03:18 +0000
Message-ID: <22101.c274884978@nixpkgs.nixlore.dev>
In-Reply-To: <22101@nixpkgs.nixlore.dev>
References: <22101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22101#issuecomment-274884978
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes we can put an assert in fetch*. Probably a good idea now… Do we want
to allow overriding the assert with a special parameter? Is there 
a reason not to block MD5?
