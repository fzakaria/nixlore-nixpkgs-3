From: "setzer22" <setzer22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos graphical install ISO results in black screen on vmware workstation
Date: Fri, 05 Jun 2020 07:22:18 +0000
Message-ID: <16569.c639306077@nixpkgs.nixlore.dev>
In-Reply-To: <16569@nixpkgs.nixlore.dev>
References: <16569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16569#issuecomment-639306077
X-GitHub-Login: setzer22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lykathia  Thanks for reporting this! I actually experienced your same issue, but I'd forgotten I posted this here. 

My VM had also been assigned to little RAM for the KDE desktop to load. After assigning it more memory I was able to install NixOS under a VMWare just fine :sweat_smile: I also used it quite a bit with no noticeable issues, so I think this could me barked as solved.
