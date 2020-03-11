From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: allow unsetting the --buildtype flag
Date: Wed, 11 Mar 2020 12:44:01 +0000
Message-ID: <82264.c597610832@nixpkgs.nixlore.dev>
In-Reply-To: <82264@nixpkgs.nixlore.dev>
References: <82264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82264#issuecomment-597610832
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the motivation behind this? How would this differ from just seeing it to the build type of your choice? **Edit:** Somehow missed it the OP. Yeah, this is not really a best practice but I guess we can support it. 

What is `@Q`?

Also this should go to staging branch since it is a mass rebuild.
