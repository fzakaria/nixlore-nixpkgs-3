From: "rohitasva" <rohitasva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dd-agent: added pg8000 python module as dependency
Date: Thu, 13 Aug 2015 16:54:33 +0000
Message-ID: <9222.c130759342@nixpkgs.nixlore.dev>
In-Reply-To: <9222@nixpkgs.nixlore.dev>
References: <9222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9222#issuecomment-130759342
X-GitHub-Login: rohitasva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to re-produce the error:

dd-agent:
  NixOS version: 15.07pre66213.9d5508d (Dingo)
  Git version: 2.4.6
When I install dd-agent as a module and provide the configuration for postgres, "dd-agent info" command complains about "no pg8000 module found"

posgresql:
  NixOS version: 15.07pre66213.9d5508d (Dingo)
  Git version: 2.4.6
On a fresh deploy the module doesn't run the script mentioned in initialScript section of the module.
