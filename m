From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xen-bridge sets incorrect netmask when using non default values for bridge adress/netmask
Date: Fri, 28 Apr 2017 08:04:01 +0000
Message-ID: <24588.c297935061@nixpkgs.nixlore.dev>
In-Reply-To: <24588@nixpkgs.nixlore.dev>
References: <24588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24588#issuecomment-297935061
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @praduca, can you check if pull request #25281 solves your problem?

Overall, I agree that the networking code in the xen service needs rework, but we can fix this particular issue easily, as the code setting the netmask was simply missing.
