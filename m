From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam fails to start on unstable
Date: Wed, 15 Feb 2017 03:49:52 +0000
Message-ID: <22811.c279909931@nixpkgs.nixlore.dev>
In-Reply-To: <22811@nixpkgs.nixlore.dev>
References: <22811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22811#issuecomment-279909931
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you delete `/home/ronny/.local/share/Steam` and then try again if you don't have anything important in that directory. Otherwise you might try fixing the owner of the file mentioned and the parent directories.
