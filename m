From: "novoxd" <novoxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] act: init at 0.1.3
Date: Fri, 22 Nov 2019 12:06:10 +0000
Message-ID: <70615.c557507607@nixpkgs.nixlore.dev>
In-Reply-To: <70615@nixpkgs.nixlore.dev>
References: <70615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70615#issuecomment-557507607
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Foud that build not passing because of one of the dependencies no more present. The https://github.com/actions/workflow-parser with 404, seems GitHub changing their location of action repository, and code in master of act is not fixed about this. So, to pass build need to wait for act developers, when they will fix dependencies. @kalbasit @Lassulus what to do with pr - close or keep open?
