From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Documentation: rewrite Python
Date: Sat, 12 Mar 2016 21:01:05 +0000
Message-ID: <13700.c195808542@nixpkgs.nixlore.dev>
In-Reply-To: <13700@nixpkgs.nixlore.dev>
References: <13700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13700#issuecomment-195808542
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra both me and Fridh lately contribute most to Python ecosystem and neither of us want to maintain docbook. I see two options to make everyone happy:
- we allow markdown and docbook formats in nixpkgs only
- we split off python documentation separately and provide a link from nixpkgs manual
