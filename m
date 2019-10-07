From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernate acts the same as shut down
Date: Mon, 07 Oct 2019 15:14:26 +0000
Message-ID: <70548.c539061054@nixpkgs.nixlore.dev>
In-Reply-To: <70548@nixpkgs.nixlore.dev>
References: <70548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70548#issuecomment-539061054
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, if the second command produces this it's likely, as @vvs- pointed out, there's a silent kernel crash at the booting stage related to hibernation.

@vanceism7 You did mention this worked in Manjaro, it's likely they held newer package versions than 19.03 and perhaps used a newer kernel. Have you tried using a newer kernel?
