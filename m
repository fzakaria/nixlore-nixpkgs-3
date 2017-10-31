From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't override stdenv phases with empty strings
Date: Tue, 31 Oct 2017 23:13:30 +0000
Message-ID: <29583.c340934372@nixpkgs.nixlore.dev>
In-Reply-To: <29583@nixpkgs.nixlore.dev>
References: <29583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29583#issuecomment-340934372
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, but that's dependent on an implementation detail not normally exposed to users (the fact that the ${var:-default} feature of bash is used).

Where is this recommended? Is it in the manual?
