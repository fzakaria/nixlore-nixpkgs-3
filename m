From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage: files modified time are lost
Date: Wed, 06 Feb 2019 16:50:54 +0000
Message-ID: <54955.c461097288@nixpkgs.nixlore.dev>
In-Reply-To: <54955@nixpkgs.nixlore.dev>
References: <54955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54955#issuecomment-461097288
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can do much about this? We set time to 1970 on purpose to keep builds reproducible
