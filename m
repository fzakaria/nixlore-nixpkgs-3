From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add kippo SSH honeypot service.
Date: Sat, 28 Dec 2013 21:50:39 +0000
Message-ID: <1407.c31305717@nixpkgs.nixlore.dev>
In-Reply-To: <1407@nixpkgs.nixlore.dev>
References: <1407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1407#issuecomment-31305717
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker Re: "nix friendly"  I'm not sure exactly what you mean.

Do you mean using lines like this: 
--replace "data_path = data" "data_path = $KIPPO_DATA_DIR" \
and then adding defaults and variables during install?

Also, I'm not well versed in python packaging, so I'd appreciate help in porting kippo to use easy_install so buildPythonPackage can sanely handle it.  Currently it just runs twistd, there isn't much "install" needed, just configuration management.
