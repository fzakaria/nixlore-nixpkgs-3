From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mariadb darwin
Date: Mon, 15 Jun 2015 16:43:45 +0000
Message-ID: <8347.c112132077@nixpkgs.nixlore.dev>
In-Reply-To: <8347@nixpkgs.nixlore.dev>
References: <8347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8347#issuecomment-112132077
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ncurses changes need to be rebased to staging since we won't be adding this directly to master. I'm not a huge fan of bashisms but this change probably works. The only other downside is that it depends on the naming scheme containing a w and no other library suffix characters.
