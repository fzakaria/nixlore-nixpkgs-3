From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM GTK greeter doesn't switch to greeter VT
Date: Wed, 01 May 2019 17:30:50 +0000
Message-ID: <60651.c488351307@nixpkgs.nixlore.dev>
In-Reply-To: <60651@nixpkgs.nixlore.dev>
References: <60651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60651#issuecomment-488351307
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure this is https://github.com/the-cavalry/light-locker/issues/138 and we noticed it in https://github.com/NixOS/nixpkgs/issues/60082#issuecomment-485851550

The most helpful issue I've glanced at was https://github.com/the-cavalry/light-locker/issues/114
and details with using `modesetting` vs `intel` driver.

Also reports of slick-greeter somehow being immune to the issue.
