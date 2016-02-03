From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nix packages for plugins for Jenkins + allow using them in the service config.
Date: Wed, 03 Feb 2016 09:56:20 +0000
Message-ID: <12743.c179136395@nixpkgs.nixlore.dev>
In-Reply-To: <12743@nixpkgs.nixlore.dev>
References: <12743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12743#issuecomment-179136395
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. :-)
The version that is in the URL for the jenkins.war and the plugins should be, AFAIK, the same. I'd expect the script here:
- https://github.com/teh/jenkins-plugins-to-nix/blob/master/metadata.py#L47

To generate URLs containing the same version value as used for the jenkins.war. Perhaps have the script accept version as an argument?

Also, a link to the jenkins-plugins-to-nix repo contained within the jenkins/default.nix would be nice! Save future developers some time figuring out how to generate the plugins file.
